#!/usr/bin/env python3
"""F2: the definition check at Act-family scope (executable check).

The kernel-proved definition check in this repo is LOCAL SCOPE by
design: a DefinitionRef counts as a fault when its term is not
defined in the same instrument (10,441 faults, results/
faults-defRefs.csv, proved per instrument in Gen/). Many of those
terms are defined in the enabling Act and used in its regulations,
which is normal drafting. This tool measures the FAMILY SCOPE: a
term counts as defined if it is defined anywhere in the
instrument's Act family: the enabling Act plus all regulations made
under it, same language.

This is an executable check, not a proof. No Lean shards are
generated for this layer, for the same reason none are generated
for duplicates, divergences, or the F1 plain-text finder: the check
is a program, and its output is a results file. The kernel-proved
local-scope layer is not touched: this tool recomputes the local
faults from the parse cache and asserts they match
results/faults-defRefs.csv exactly before it reports anything.

Family map: how a regulation is tied to its enabling Act.

- The Justice Canada LIMS XML carries the link in the regulation's
  Identification block:

    <EnablingAuthority>
      <XRefExternal reference-type="act" link="A-2">
        AERONAUTICS ACT
      </XRefExternal>
    </EnablingAuthority>

  The `link` attribute is the enabling Act's chapter. Chapter
  spellings are canonicalised with the same canon() the generator
  uses (tools/generate.py), then matched against the same
  language's Act chapters.
- A regulation can name several enabling Acts (several
  XRefExternal children). Such a regulation belongs to each of
  those Acts' families. The families do NOT merge through it:
  the family of an Act is that Act plus the regulations made
  under it, and one shared regulation does not pull another
  Act's regulations into the first Act's family.
- One regulation per language also names another regulation as
  an authority (reference-type="regulation"); in both cases the
  named regulation sits under the same enabling Act the
  regulation itself names, so the link adds nothing. The tool
  still resolves it, by inheriting the named regulation's
  enabling Acts.
- Some XRefExternal elements carry no `link` attribute, only the
  Act's name as text. Those are matched by normalised title
  against the same language's Act titles, and counted as a
  separate, weaker evidence class. A named Act that matches no
  current Act title (a repealed or renamed Act, e.g. the Navigable
  Waters Protection Act) leaves the regulation unmapped.
- Regulations whose EnablingAuthority holds only
  <OtherAuthority>OTHER THAN STATUTORY AUTHORITY</OtherAuthority>
  have no enabling Act.
- An unmapped regulation is a family of one (itself). Every Act
  is its own family root.

Outputs:
- results/faults-defRefs-family.csv: the defRefs that remain
  faults at family scope, same columns as faults-defRefs.csv.
- results/f2-summary.json: old vs new counts and breakdowns,
  family map coverage, a mechanical classification of every
  surviving fault, and (when results/f2-remains-verdicts.json
  exists) the hand-judged classification of the sample in
  results/f2-remains-sample.csv.
- results/f2-remains-sample.csv: a seeded stratified sample of
  surviving faults with the source context of each, for hand
  classification.

Run: python3 tools/family-defs.py
"""

import csv
import json
import os
import random
import re
import sys
import unicodedata
import xml.etree.ElementTree as ET

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
XMLROOT = os.path.join(ROOT, "src-data", "laws-lois-xml")
LOCAL_CSV = os.path.join(ROOT, "results", "faults-defRefs.csv")
FAMILY_CSV = os.path.join(ROOT, "results", "faults-defRefs-family.csv")
SUMMARY = os.path.join(ROOT, "results", "f2-summary.json")
SAMPLE_CSV = os.path.join(ROOT, "results", "f2-remains-sample.csv")
VERDICTS = os.path.join(ROOT, "results", "f2-remains-verdicts.json")

REGDIR = {"en": os.path.join(XMLROOT, "eng", "regulations"),
          "fr": os.path.join(XMLROOT, "fra", "reglements")}
SAMPLE_SEED = 20261208
SAMPLE_PER_LANG = 20
HEAD_BYTES = 65536


def canon(ch):
    """Same canonicalisation as tools/generate.py."""
    c = ch.replace("_", " ").replace("–", "-").strip()
    c = re.sub(r"^(SOR|DORS|SI|TR)-", r"\1/", c)
    return c


def norm_title(s):
    s = unicodedata.normalize("NFKD", s)
    s = "".join(ch for ch in s if not unicodedata.combining(ch))
    return re.sub(r"[^a-z0-9]+", " ", s.lower()).strip()


def enabling_links(path):
    """Read a regulation XML head and return (evidence, targets).

    evidence: list of dicts, one per EnablingAuthority child found:
      {"kind": "link", "reftype": ..., "link": chapter-as-written}
      {"kind": "name", "reftype": ..., "text": Act name as written}
      {"kind": "other-authority", "text": ...}
    Returns None if no EnablingAuthority element is in the head.
    """
    with open(path, encoding="utf-8", errors="replace") as f:
        head = f.read(HEAD_BYTES)
    blocks = re.findall(r"<EnablingAuthority.*?</EnablingAuthority>",
                        head, re.S)
    if not blocks:
        return None
    out = []
    for blk in blocks:
        for m in re.finditer(
                r"<XRefExternal([^>]*)>(.*?)</XRefExternal>", blk, re.S):
            attrs, text = m.group(1), re.sub(r"<[^>]+>", "", m.group(2))
            rt = re.search(r'reference-type="([^"]*)"', attrs)
            lk = re.search(r'link="([^"]*)"', attrs)
            if lk:
                out.append({"kind": "link",
                            "reftype": rt.group(1) if rt else "",
                            "link": lk.group(1)})
            else:
                out.append({"kind": "name",
                            "reftype": rt.group(1) if rt else "",
                            "text": text.strip()})
        for m in re.finditer(r"<OtherAuthority>(.*?)</OtherAuthority>",
                             blk, re.S):
            out.append({"kind": "other-authority",
                        "text": re.sub(r"<[^>]+>", "", m.group(1)).strip()})
    return out


def build_families(cache, lang):
    """Return (enabling_acts, coverage) for one language.

    enabling_acts maps each regulation's canon(chapter) to the set
    of canon(chapter)s of its enabling Acts, resolved from the
    EnablingAuthority evidence (link attribute, or title match for
    a link-less XRefExternal; a link to another regulation inherits
    that regulation's enabling Acts). Families are per instrument,
    not equivalence classes: an Act's family is the Act plus the
    regulations whose enabling set contains it; a regulation's
    family is itself plus, for each of its enabling Acts, that
    Act's whole family.
    """
    acts = cache[f"{lang}-acts"]
    regs = cache[f"{lang}-regs"]
    act_by_canon = {canon(r["chapter"]): r for r in acts}
    reg_by_canon = {canon(r["chapter"]): r for r in regs}
    act_by_title = {}
    for r in acts:
        act_by_title.setdefault(norm_title(r["title"]), r)

    cov = {"regs_total": len(regs),
           "mapped_by_link": 0,
           "mapped_by_link_to_regulation_only": 0,
           "mapped_by_title_only": 0,
           "named_act_not_in_index": 0,
           "other_authority_only": 0,
           "no_enabling_authority_found": 0,
           "with_link_to_regulation": 0}
    direct = {}   # reg canon -> (act canons, reg canons)
    flags = {}    # reg canon -> per-evidence flags, for coverage
    for r in regs:
        path = os.path.join(REGDIR[lang], r["file"])
        ev = enabling_links(path)
        me = canon(r["chapter"])
        if ev is None:
            direct[me] = (set(), set())
            flags[me] = {"none": True}
            continue
        act_links, reg_links = set(), set()
        link_hit = title_hit = False
        saw_name = saw_other = False
        for e in ev:
            if e["kind"] == "link":
                c = canon(e["link"])
                if c in act_by_canon:
                    act_links.add(c)
                    link_hit = True
                elif c in reg_by_canon:
                    reg_links.add(c)
                # a link that resolves to nothing in the index
                # leaves the regulation unmapped, counted below
            elif e["kind"] == "name":
                saw_name = True
                t = act_by_title.get(norm_title(e["text"]))
                if t is not None:
                    act_links.add(canon(t["chapter"]))
                    title_hit = True
            elif e["kind"] == "other-authority":
                saw_other = True
        direct[me] = (act_links, reg_links)
        flags[me] = {"link": link_hit, "title": title_hit,
                     "name": saw_name, "other": saw_other,
                     "reglink": bool(reg_links)}

    enabling = {}

    def resolve(rc, seen):
        if rc in enabling:
            return enabling[rc]
        if rc in seen:
            return set()
        seen = seen | {rc}
        act_links, reg_links = direct.get(rc, (set(), set()))
        out = set(act_links)
        for q in reg_links:
            out |= resolve(q, seen)
        enabling[rc] = out
        return out

    for rc in direct:
        resolve(rc, set())
    for rc, fl in flags.items():
        if fl.get("reglink"):
            cov["with_link_to_regulation"] += 1
        if fl.get("none"):
            cov["no_enabling_authority_found"] += 1
        elif fl["link"]:
            cov["mapped_by_link"] += 1
        elif fl["title"]:
            cov["mapped_by_title_only"] += 1
        elif enabling.get(rc):
            cov["mapped_by_link_to_regulation_only"] += 1
        elif fl["name"]:
            cov["named_act_not_in_index"] += 1
        elif fl["other"]:
            cov["other_authority_only"] += 1
        else:
            cov["no_enabling_authority_found"] += 1
    return enabling, cov


BLOCK_TAGS = ("Subsection", "Paragraph", "Subparagraph", "Clause",
              "Subclause", "Definition", "Section", "Text")


def context_for(path, site, term):
    """Text around a DefinitionRef use: the smallest enclosing
    block of the section the cache names as the site."""
    ctx, _, label = site.partition(":")
    try:
        root = ET.parse(path).getroot()
    except ET.ParseError:
        return ""
    def text_of(e):
        return re.sub(r"\s+", " ", "".join(e.itertext())).strip()

    # Locate the Section element the site names, then take the
    # smallest enclosing block that holds a matching DefinitionRef.
    target_section = []

    def find_section(e, cur_ctx, sched):
        if e.tag == "Schedule":
            sched[0] += 1
            cur_ctx = f"sch{sched[0]}"
        if e.tag == "Section":
            lab = ""
            for c in e:
                if c.tag == "Label":
                    lab = text_of(c)
                    break
            if f"{cur_ctx}:{lab}" == site:
                target_section.append(e)
                return True
        for c in e:
            if find_section(c, cur_ctx, sched):
                return True
        return False

    if ctx == "frontmatter":
        scope = root
    else:
        find_section(root, "body", [0])
        scope = target_section[0] if target_section else root

    best = None

    def search(e):
        nonlocal best
        if e.tag == "DefinitionRef" and text_of(e) == term:
            return True
        for c in e:
            if search(c):
                if e.tag in BLOCK_TAGS and e.tag != "Text":
                    t = text_of(e)
                    if best is None or len(t) < len(best):
                        best = t
                return True
        return False

    search(scope)
    if best is None:
        best = text_of(scope)
    if len(best) > 400:
        i = best.lower().find(term.lower())
        if i >= 0:
            lo = max(0, i - 180)
            best = ("..." if lo else "") + best[lo:i + 220]
        else:
            best = best[:400]
    return best


def main():
    with open(CACHE, encoding="utf-8") as f:
        cache = json.load(f)

    groups = ["en-acts", "en-regs", "fr-acts", "fr-regs"]
    rec_of = {}
    rec_by_canon = {}
    for g in groups:
        for r in cache[g]:
            rec_of[(g, r["chapter"])] = r
            rec_by_canon[(g, canon(r["chapter"]))] = r

    # 1. Recompute the LOCAL faults and check them against the
    # kernel-proved list. If this fails, nothing else is reported.
    local_rows = []
    for g in groups:
        for r in cache[g]:
            dset = set(r["defs"])
            for site, term, *_ in r["defRefs"]:
                if term not in dset:
                    local_rows.append((g, r["chapter"], site, term))
    with open(LOCAL_CSV, newline="", encoding="utf-8") as f:
        proved = [tuple(row[:4]) for row in csv.reader(f)][1:]
    assert sorted(local_rows) == sorted(proved), \
        "recomputed local faults do not match faults-defRefs.csv"
    local_count = len(local_rows)
    print(f"local faults recomputed: {local_count} "
          f"(matches results/faults-defRefs.csv)", file=sys.stderr)

    # 2. Family map per language, family def sets, family faults.
    family_defs = {}   # (group, chapter) -> set of terms
    fam_roots_of = {}  # (group, chapter) -> set of family root keys
    coverage = {}
    fam_stats = {}
    for lang in ("en", "fr"):
        enabling, cov = build_families(cache, lang)
        coverage[lang] = cov
        acts = cache[f"{lang}-acts"]
        regs = cache[f"{lang}-regs"]
        act_regs = {}
        for r in regs:
            for a in enabling.get(canon(r["chapter"]), set()):
                act_regs.setdefault(a, set()).add(canon(r["chapter"]))
        act_fam_defs = {}
        for r in acts:
            ac = canon(r["chapter"])
            s = set(r["defs"])
            for rc in act_regs.get(ac, set()):
                s.update(rec_by_canon[(f"{lang}-regs", rc)]["defs"])
            act_fam_defs[ac] = s
            family_defs[(f"{lang}-acts", r["chapter"])] = s
            fam_roots_of[(f"{lang}-acts", r["chapter"])] = {("act", ac)}
        for r in regs:
            rc = canon(r["chapter"])
            es = enabling.get(rc, set())
            s = set(r["defs"])
            for a in es:
                s.update(act_fam_defs[a])
            family_defs[(f"{lang}-regs", r["chapter"])] = s
            fam_roots_of[(f"{lang}-regs", r["chapter"])] = (
                {("act", a) for a in es} if es else {("reg", rc)})
        fam_stats[lang] = {
            "acts_total": len(acts),
            "acts_with_regulations": len(act_regs),
            "largest_act_family_instruments":
                max(1 + len(v) for v in act_regs.values()),
            "regulations_mapped": sum(
                1 for r in regs
                if enabling.get(canon(r["chapter"]))),
            "regulations_unmapped_family_of_one": sum(
                1 for r in regs
                if not enabling.get(canon(r["chapter"]))),
        }

    family_rows = []
    for g in groups:
        for r in cache[g]:
            fdefs = family_defs[(g, r["chapter"])]
            for site, term, *_ in r["defRefs"]:
                if term not in fdefs:
                    family_rows.append((g, r["chapter"], site, term))
    family_rows.sort()
    with open(FAMILY_CSV, "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f, quoting=csv.QUOTE_ALL)
        w.writerow(["group", "chapter", "site", "target"])
        w.writerows(family_rows)
    new_count = len(family_rows)

    def breakdown(rows):
        out = {}
        for g in groups:
            out[g] = sum(1 for r in rows if r[0] == g)
        out["en"] = out["en-acts"] + out["en-regs"]
        out["fr"] = out["fr-acts"] + out["fr-regs"]
        out["acts"] = out["en-acts"] + out["fr-acts"]
        out["regs"] = out["en-regs"] + out["fr-regs"]
        out["total"] = len(rows)
        return out

    # 3. Mechanical classification of every surviving fault:
    # is the term defined in some OTHER family of the same
    # language, or nowhere in that language at all?
    term_roots = {}
    for lang in ("en", "fr"):
        troots = {}
        for g in (f"{lang}-acts", f"{lang}-regs"):
            for r in cache[g]:
                for t in r["defs"]:
                    troots.setdefault(t, set()).update(
                        fam_roots_of[(g, r["chapter"])])
        term_roots[lang] = troots

    mech = {"defined_in_another_family": 0,
            "defined_nowhere_in_language": 0}
    mech_by_lang = {lang: dict(mech) for lang in ("en", "fr")}
    for g, ch, site, term in family_rows:
        lang = g[:2]
        own = fam_roots_of[(g, ch)]
        roots = term_roots[lang].get(term, set())
        if roots - own:
            cls = "defined_in_another_family"
        else:
            cls = "defined_nowhere_in_language"
        mech[cls] += 1
        mech_by_lang[lang][cls] += 1

    # 4. Seeded stratified sample of survivors, with context, for
    # hand classification.
    rng = random.Random(SAMPLE_SEED)
    sample = []
    for lang in ("en", "fr"):
        rows = [r for r in family_rows if r[0].startswith(lang)]
        for g, ch, site, term in rng.sample(rows, SAMPLE_PER_LANG):
            rec = rec_of[(g, ch)]
            sub = {"en-acts": "eng/acts", "en-regs": "eng/regulations",
                   "fr-acts": "fra/lois",
                   "fr-regs": "fra/reglements"}[g]
            ctx_text = context_for(
                os.path.join(XMLROOT, sub, rec["file"]), site, term)
            own = fam_roots_of[(g, ch)]
            mcls = ("defined_in_another_family"
                    if term_roots[lang].get(term, set()) - own
                    else "defined_nowhere_in_language")
            sample.append([g, ch, site, term, mcls, ctx_text])
    with open(SAMPLE_CSV, "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f, quoting=csv.QUOTE_ALL)
        w.writerow(["group", "chapter", "site", "target",
                    "mechanical_class", "context"])
        w.writerows(sample)

    summary = {
        "unit": "F2 definition family scope (executable check, "
                "tools/family-defs.py)",
        "scope_local": {
            "definition": "term defined in the same instrument",
            "layer": "kernel-proved (Gen/ theorems, by decide)",
            "faults": local_count,
            "file": "results/faults-defRefs.csv",
            "recomputed_from_cache_matches_proved_file": True,
        },
        "scope_family": {
            "definition": "term defined anywhere in the instrument's "
                          "Act family (enabling Act plus all "
                          "regulations made under it, same language)",
            "layer": "executable check, no Lean shards",
            "faults": new_count,
            "file": "results/faults-defRefs-family.csv",
        },
        "drop": local_count - new_count,
        "breakdown_local": breakdown(local_rows),
        "breakdown_family": breakdown(family_rows),
        "family_map": {
            "evidence": "EnablingAuthority element in the "
                        "regulation's Identification block of the "
                        "LIMS XML: XRefExternal link attribute "
                        "matched to the same language's Act "
                        "chapters with the generator's canon(); "
                        "XRefExternal without a link matched by "
                        "normalised Act title; OtherAuthority "
                        "means no statutory enabling Act",
            "coverage": coverage,
            "families": fam_stats,
        },
        "what_remains": {
            "mechanical_classification_all_survivors": mech,
            "mechanical_by_lang": mech_by_lang,
            "sample": {
                "seed": SAMPLE_SEED,
                "per_lang": SAMPLE_PER_LANG,
                "size": len(sample),
                "file": "results/f2-remains-sample.csv",
            },
        },
    }
    if os.path.exists(VERDICTS):
        with open(VERDICTS, encoding="utf-8") as f:
            verdicts = json.load(f)
        counts = {}
        for v in verdicts.values():
            counts[v["class"]] = counts.get(v["class"], 0) + 1
        summary["what_remains"]["sample_hand_classification"] = {
            "judged": len(verdicts),
            "by_class": counts,
            "file": "results/f2-remains-verdicts.json",
            "classes": {
                "defined_in_other_act":
                    "defined-term use; the text itself points to a "
                    "definition in a different Act or instrument "
                    "(incorporation by reference)",
                "defined_in_family_uncounted_form":
                    "the term is defined in the same instrument or "
                    "its Act family, in a form the tag-based def "
                    "extraction does not count: a definition stated "
                    "in a section or subsection rather than a "
                    "Definition element, or a different string form "
                    "of the term",
                "defined_nowhere_found":
                    "defined-term use; no definition found "
                    "anywhere in federal law in this language",
                "plain_language_use":
                    "the words are used in their ordinary sense, "
                    "not as a defined term",
            },
        }
    with open(SUMMARY, "w", encoding="utf-8") as f:
        json.dump(summary, f, indent=1, ensure_ascii=False)
        f.write("\n")
    print(f"family faults: {new_count} (local {local_count}, "
          f"drop {local_count - new_count})", file=sys.stderr)


if __name__ == "__main__":
    main()
