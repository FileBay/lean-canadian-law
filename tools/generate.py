#!/usr/bin/env python3
"""Generator: Justice Canada laws-lois-xml -> Lean shards + results.

Usage:
  python3 tools/generate.py parse    # parse XML, write cache JSON (src-data/cache.json)
  python3 tools/generate.py emit     # from cache: write CaLaw/Index.lean, Gen/*.lean, results/*
  python3 tools/generate.py all      # parse + emit
  python3 tools/generate.py emit --only C-46   # emit one instrument's shard (test mode)

Source: a clone of https://github.com/justicecanada/laws-lois-xml
pointed to by --src (default: src-data/laws-lois-xml).
The XML is NOT vendored into this repo; see REPRODUCE.md.

Semantics mirror CaLaw/Basic.lean exactly:
  internalFaults: internal refs whose target label is not a section label
                  of the same instrument (flat label list, document order).
  externalFaults: external refs whose `link` chapter is not in the same
                  language's federal chapter index (missing link = "").
  defRefFaults:   DefinitionRefs whose term is not defined in the same
                  instrument.
Duplicate designations and EN/FR divergences are executable checks only
(this script); they are reported in results/, not proved in Lean.
"""
import argparse, json, os, re, sys
import xml.etree.ElementTree as ET

SUB_KINDS = {
    "Subsection": "ss", "Paragraph": "p", "Subparagraph": "sp",
    "Clause": "cl", "Subclause": "scl", "Subsubclause": "sscl",
    "Definition": "def",
    "ContinuedSectionSubsection": "cont", "ContinuedSubsection": "cont",
    "ContinuedParagraph": "contp", "ContinuedSubparagraph": "contsp",
}

def txt(e):
    if e is None:
        return ""
    return " ".join("".join(e.itertext()).split())

def parse_file(path):
    root = ET.parse(path).getroot()
    chapter = ""
    for tag in ("ConsolidatedNumber", "InstrumentNumber"):
        e = root.find(f".//{tag}")
        if e is not None and txt(e):
            chapter = txt(e)
            break
    title = ""
    for tag in ("ShortTitle", "LongTitle"):
        e = root.find(f".//{tag}")
        if e is not None and txt(e):
            title = txt(e)
            break
    sections, defs = [], []
    internal, external, defrefs = [], [], []
    sched = [0]

    def site_of(ctx, label):
        return f"{ctx}:{label}"

    def walk(e, ctx, cur_site):
        if e.tag == "Schedule":
            sched[0] += 1
            ctx = f"sch{sched[0]}"
        if e.tag == "Section":
            lab = ""
            for c in e:
                if c.tag == "Label":
                    lab = txt(c)
                    break
            subs = []
            for d in e.iter():
                if d.tag in SUB_KINDS and d is not e:
                    if d.tag == "Definition":
                        term = ""
                        for ttag in ("DefinedTermEn", "DefinedTermFr", "DefinedTerm"):
                            t = d.find(f".//{ttag}")
                            if t is not None and txt(t):
                                term = txt(t)
                                break
                        subs.append(f"def:{term}")
                        if term:
                            defs.append(term)
                    else:
                        slab = ""
                        for c in d:
                            if c.tag == "Label":
                                slab = txt(c)
                                break
                        subs.append(f"{SUB_KINDS[d.tag]}:{slab}")
            sections.append({"ctx": ctx, "label": lab, "subs": subs})
            cur_site = site_of(ctx, lab)
        if e.tag == "XRefInternal":
            internal.append([cur_site, txt(e)])
        elif e.tag == "XRefExternal":
            external.append([cur_site, e.get("link") or ""])
        elif e.tag == "DefinitionRef":
            defrefs.append([cur_site, txt(e)])
        for c in e:
            walk(c, ctx, cur_site)

    walk(root, "body", "frontmatter")
    return {"chapter": chapter, "title": title, "sections": sections,
            "defs": defs, "internalRefs": internal, "externalRefs": external,
            "defRefs": defrefs}

def collect(src):
    groups = {}
    layout = {
        "en-acts": "eng/acts", "en-regs": "eng/regulations",
        "fr-acts": "fra/lois", "fr-regs": "fra/reglements",
    }
    for gname, sub in layout.items():
        d = os.path.join(src, sub)
        files = sorted(f for f in os.listdir(d) if f.endswith(".xml"))
        out = []
        for f in files:
            rec = parse_file(os.path.join(d, f))
            rec["file"] = f
            if not rec["chapter"]:
                rec["chapter"] = f[:-4].replace("_", " ")
            out.append(rec)
        groups[gname] = out
        print(f"{gname}: {len(out)} instruments", file=sys.stderr)
    return groups

# ---------------- Lean emission ----------------

def esc(s):
    return (s.replace("\\", "\\\\").replace('"', '\\"')
             .replace("\n", " ").replace("\r", " "))

def lean_str(s):
    return '"' + esc(s) + '"'

def lean_str_list(xs):
    return "[" + ", ".join(lean_str(x) for x in xs) + "]"

def lean_pairs(xs):
    return "[" + ", ".join(f"({lean_str(a)}, {lean_str(b)})" for a, b in xs) + "]"

CHUNK = 250

def chunked(name, items, render):
    """Emit chunk defs of at most CHUNK items and return the join expression.
    One giant list literal overflows the elaborator stack on the big
    instruments (Criminal Code: 1,835 sections, 10,756 subdivisions)."""
    if len(items) <= CHUNK:
        return [], render[0](items)
    lines, names = [], []
    for ci in range(0, len(items), CHUNK):
        nm = f"{name}_{ci // CHUNK}"
        lines.append(f"def {nm} : {render[1]} := {render[0](items[ci:ci + CHUNK])}")
        names.append(nm)
    return lines, " ++ ".join(names)

def lean_triples(xs):
    return "[" + ", ".join("(%s, %s, %d)" % (lean_str(a), lean_str(b), n) for a, b, n in xs) + "]"

ITEM_BUDGET = 2000

def lean_instr(rec, idx, ext_triples, int_triples, defr_triples):
    lines = []
    # Sections are chunked by item budget (sections + their subdivision
    # strings), not by section count: the Income Tax Act has sections
    # with over 1,300 subdivisions (s. 248), and a 250-section chunk of
    # it overflowed the elaborator recursion limit (maxRecDepth 8192).
    sec_chunks, cur, cur_items = [], [], 0
    for s in rec["sections"]:
        item = "{ ctx := %s, label := %s, subs := %s }" % (
            lean_str(s["ctx"]), lean_str(s["label"]), lean_str_list(s["subs"]))
        w = 1 + len(s["subs"])
        if cur and cur_items + w > ITEM_BUDGET:
            sec_chunks.append(cur)
            cur, cur_items = [], 0
        cur.append(item)
        cur_items += w
    if cur:
        sec_chunks.append(cur)
    if len(sec_chunks) <= 1:
        sec_expr = "[" + ", ".join(sec_chunks[0] if sec_chunks else []) + "]"
    else:
        names = []
        for ci, ch in enumerate(sec_chunks):
            nm = f"instr_{idx}_sections_{ci}"
            lines.append("def %s : List Section := [%s]" % (nm, ", ".join(ch)))
            names.append(nm)
        sec_expr = " ++ ".join(names)
    trip_type = "List (String × String × Nat)"
    l2, defs_expr = chunked(f"instr_{idx}_defs", rec["defs"],
                            (lambda xs: lean_str_list(xs), "List String"))
    lines += l2
    if not l2:
        defs_expr = lean_str_list(rec["defs"])
    l2, int_expr = chunked(f"instr_{idx}_internalRefs", int_triples,
                           (lambda ys: lean_triples(ys), trip_type))
    lines += l2
    if not l2:
        int_expr = lean_triples(int_triples)
    l2, defr_expr = chunked(f"instr_{idx}_defRefs", defr_triples,
                            (lambda ys: lean_triples(ys), trip_type))
    lines += l2
    if not l2:
        defr_expr = lean_triples(defr_triples)
    l2, ext_expr = chunked(f"instr_{idx}_externalRefs", ext_triples,
                           (lambda ys: lean_triples(ys), trip_type))
    lines += l2
    if not l2:
        ext_expr = lean_triples(ext_triples)
    lines.append("def instr_%d : Instr := { chapter := %s, title := %s, sections := %s, "
                 "defs := %s, internalRefs := %s, externalRefs := %s, defRefs := %s }"
                 % (idx, lean_str(rec["chapter"]), lean_str(rec["title"]),
                    sec_expr, defs_expr, int_expr, ext_expr, defr_expr))
    return "\n".join(lines)

def canon(ch):
    """Canonical chapter form for matching `link` attributes to index
    chapters. The XML writes the same chapter several ways:
    `C.R.C.,_c._945` in a link vs `C.R.C., c. 945` in the index,
    `SOR-87-19` in a link vs `SOR/87-19` in the index, en dashes
    for hyphens. Canonicalisation is generator-side (executable);
    the Lean check then verifies the matched index chapter string
    sits at the claimed index position."""
    c = ch.replace("_", " ").replace("–", "-").strip()
    c = re.sub(r"^(SOR|DORS|SI|TR)-", r"\1/", c)
    return c

def faults(rec, chpos, nchapters):
    labels = [s["label"] for s in rec["sections"]]
    lset = set(labels)
    internal = [r for r in rec["internalRefs"] if r[1] not in lset]
    external = [r for r in rec["externalRefs"] if canon(r[1]) not in chpos]
    dset = set(rec["defs"])
    defrefs = [r for r in rec["defRefs"] if r[1] not in dset]
    return internal, external, defrefs

def weight(rec):
    nsubs = sum(len(s["subs"]) for s in rec["sections"])
    nrefs = len(rec["internalRefs"]) + len(rec["externalRefs"]) + len(rec["defRefs"])
    return 30 * len(rec["sections"]) + nsubs + 15 * nrefs + 200

def emit(cache, outdir, only=None):
    groups = cache
    os.makedirs(os.path.join(outdir, "Gen"), exist_ok=True)
    os.makedirs(os.path.join(outdir, "results"), exist_ok=True)
    chapters = {}
    for lang in ("en", "fr"):
        ch = []
        for g in (f"{lang}-acts", f"{lang}-regs"):
            ch += [r["chapter"] for r in groups[g]]
        chapters[lang] = ch
    # Index module
    with open(os.path.join(outdir, "CaLaw", "Index.lean"), "w") as f:
        f.write("/-! Generated by tools/generate.py from the Justice Canada\n"
                "    laws-lois-xml chapter lists. Do not edit by hand. -/\n")
        f.write("namespace CaLaw\n\n")
        for lang in ("en", "fr"):
            ch = chapters[lang]
            chunks = [ch[i:i + 400] for i in range(0, len(ch), 400)]
            for ci, chunk in enumerate(chunks):
                f.write(f"def chapters{lang.upper()}Part{ci} : List String :=\n  {lean_str_list(chunk)}\n\n")
            joined = f"chapters{lang.upper()}Part{len(chunks) - 1}"
            for ci in range(len(chunks) - 2, -1, -1):
                joined = f"chapters{lang.upper()}Part{ci} ++ ({joined})"
            f.write(f"def chapters{lang.upper()} : List String :=\n  {joined}\n\n")
        f.write("end CaLaw\n")
    results = {"instruments": {}, "sections": 0, "subdivisions": 0,
               "internalRefs": 0, "externalRefs": 0, "defRefs": 0,
               "faults": {"internal": 0, "external": 0, "defRefs": 0,
                          "externalMissingLink": 0, "duplicates": 0}}
    fault_rows = {"internal": [], "external": [], "defRefs": []}
    dup_rows = []
    gid = 0
    shard_files = []
    for gname in ("en-acts", "en-regs", "fr-acts", "fr-regs"):
        lang = gname[:2]
        chset = set(chapters[lang])
        recs = groups[gname]
        results["instruments"][gname] = len(recs)
        # shard packing, sequential by chapter order
        shards, cur, curw = [], [], 0
        for rec in recs:
            w = weight(rec)
            if cur and curw + w > 120000:
                shards.append(cur); cur, curw = [], 0
            cur.append(rec); curw += w
        if cur:
            shards.append(cur)
        for si, shard in enumerate(shards, 1):
            name = f"{gname}-{si:02d}"
            lines = [f"-- Generated shard {name} by tools/generate.py. Do not edit by hand.",
                     "import CaLaw.Basic", "import CaLaw.Index", "",
                     "set_option maxRecDepth 8192", "set_option maxHeartbeats 0", "",
                     "namespace CaLaw.Gen", ""]
            chpos = {}
            for pos, c in enumerate(chapters[lang]):
                chpos.setdefault(canon(c), pos)
            for rec in shard:
                gid += 1
                if only and rec["chapter"] != only:
                    continue
                fi, fe, fd = faults(rec, chpos, len(chapters[lang]))
                ext_triples = []
                for site, link in rec["externalRefs"]:
                    pos = chpos.get(canon(link))
                    if pos is None:
                        ext_triples.append((site, link, len(chapters[lang])))
                    else:
                        ext_triples.append((site, chapters[lang][pos], pos))
                labpos = {}
                for pos, s in enumerate(rec["sections"]):
                    labpos.setdefault(s["label"], pos)
                int_triples = [(site, tgt, labpos.get(tgt, len(rec["sections"])))
                               for site, tgt in rec["internalRefs"]]
                defpos = {}
                for pos, t in enumerate(rec["defs"]):
                    defpos.setdefault(t, pos)
                defr_triples = [(site, term, defpos.get(term, len(rec["defs"])))
                                for site, term in rec["defRefs"]]
                lines.append(lean_instr(rec, gid, ext_triples, int_triples, defr_triples))
                lines.append(f"theorem instr_{gid}_internal : internalFaults instr_{gid} = {lean_pairs(fi)} := by decide")
                lines.append(f"theorem instr_{gid}_external : externalFaults chapters{lang.upper()} instr_{gid} = {lean_pairs(fe)} := by decide")
                lines.append(f"theorem instr_{gid}_defrefs : defRefFaults instr_{gid} = {lean_pairs(fd)} := by decide")
                lines.append("")
                results["sections"] += len(rec["sections"])
                results["subdivisions"] += sum(len(s["subs"]) for s in rec["sections"])
                results["internalRefs"] += len(rec["internalRefs"])
                results["externalRefs"] += len(rec["externalRefs"])
                results["defRefs"] += len(rec["defRefs"])
                results["faults"]["internal"] += len(fi)
                results["faults"]["external"] += len(fe)
                results["faults"]["defRefs"] += len(fd)
                results["faults"]["externalMissingLink"] += sum(1 for r in fe if r[1] == "")
                bd = results["faults"].setdefault("externalBreakdown",
                        {"missingLink": 0, "gazette": 0, "const": 0, "notInIndex": 0})
                for r in fe:
                    if r[1] == "":
                        bd["missingLink"] += 1
                    elif r[1] in ("gazette", "const"):
                        bd[r[1]] += 1
                    else:
                        bd["notInIndex"] += 1
                for kind, rows, fl in (("internal", fault_rows["internal"], fi),
                                       ("external", fault_rows["external"], fe),
                                       ("defRefs", fault_rows["defRefs"], fd)):
                    for site, target in fl:
                        rows.append([gname, rec["chapter"], site, target])
                # duplicates (executable only)
                seen, dups = set(), set()
                for s in rec["sections"]:
                    k = (s["ctx"], s["label"])
                    if k in seen:
                        dups.add(k)
                    seen.add(k)
                for ctx, lab in sorted(dups):
                    dup_rows.append([gname, rec["chapter"], f"{ctx}:{lab}"])
                results["faults"]["duplicates"] += len(dups)
            lines.append("end CaLaw.Gen")
            if only and not any(only in l for l in lines):
                continue
            path = os.path.join(outdir, "Gen", name + ".lean")
            with open(path, "w") as f:
                f.write("\n".join(lines) + "\n")
            shard_files.append(path)
    # EN/FR divergences (executable only)
    def pairkey(ch):
        return (ch.replace("DORS", "SOR").replace("TR/", "SI/")
                  .replace(", ch. ", ", c. ").replace(" art. ", " s. ")
                  .replace("C.P. ", "P.C. ").replace("–", "-"))
    div_rows = []
    for kind in ("acts", "regs"):
        en = {pairkey(r["chapter"]): r for r in groups[f"en-{kind}"]}
        fr = {pairkey(r["chapter"]): r for r in groups[f"fr-{kind}"]}
        for k in sorted(set(en) | set(fr)):
            if k not in en:
                div_rows.append([kind, k, "instrument only in French", "", ""])
                continue
            if k not in fr:
                div_rows.append([kind, k, "instrument only in English", "", ""])
                continue
            a, b = en[k], fr[k]
            sa = {(s["ctx"], s["label"]) for s in a["sections"]}
            sb = {(s["ctx"], s["label"]) for s in b["sections"]}
            for ctx, lab in sorted(sa - sb):
                div_rows.append([kind, k, "section only in English", f"{ctx}:{lab}", ""])
            for ctx, lab in sorted(sb - sa):
                div_rows.append([kind, k, "section only in French", "", f"{ctx}:{lab}"])
            ra = {t for _, t in a["internalRefs"]}
            rb = {t for _, t in b["internalRefs"]}
            for t in sorted(ra - rb):
                div_rows.append([kind, k, "internal ref target only in English", t, ""])
            for t in sorted(rb - ra):
                div_rows.append([kind, k, "internal ref target only in French", "", t])
    results["divergences"] = len(div_rows)
    results["shards"] = len(shard_files)
    # write results
    with open(os.path.join(outdir, "results", "counts.json"), "w") as f:
        json.dump(results, f, indent=1, ensure_ascii=False)
    for kind, rows in fault_rows.items():
        with open(os.path.join(outdir, "results", f"faults-{kind}.csv"), "w") as f:
            f.write("group,chapter,site,target\n")
            for r in rows:
                f.write(",".join('"%s"' % x.replace('"', '""') for x in r) + "\n")
    with open(os.path.join(outdir, "results", "duplicates.csv"), "w") as f:
        f.write("group,chapter,designation\n")
        for r in dup_rows:
            f.write(",".join('"%s"' % x.replace('"', '""') for x in r) + "\n")
    with open(os.path.join(outdir, "results", "divergences.csv"), "w") as f:
        f.write("kind,chapter,divergence,english,french\n")
        for r in div_rows:
            f.write(",".join('"%s"' % x.replace('"', '""') for x in r) + "\n")
    print(json.dumps(results, indent=1, ensure_ascii=False))
    return results

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("mode", choices=["parse", "emit", "all"])
    ap.add_argument("--src", default="src-data/laws-lois-xml")
    ap.add_argument("--out", default=".")
    ap.add_argument("--cache", default="src-data/cache.json")
    ap.add_argument("--only", default=None)
    a = ap.parse_args()
    cache = None
    if a.mode in ("parse", "all"):
        cache = collect(a.src)
        with open(a.cache, "w") as f:
            json.dump(cache, f, ensure_ascii=False)
        print(f"cache written: {a.cache}", file=sys.stderr)
    if a.mode in ("emit", "all"):
        if cache is None:
            with open(a.cache) as f:
                cache = json.load(f)
        emit(cache, a.out, only=a.only)

if __name__ == "__main__":
    main()
