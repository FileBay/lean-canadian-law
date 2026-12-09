#!/usr/bin/env python3
"""F4: trace each kernel-proved fault to the law that put it there.

For every fault row in the three kernel-proved classes (internal
dangling, external notInIndex, definition references not defined),
the citing provision is located in the instrument's XML (same
site scheme as tools/generate.py: body / schN + section label),
and its amendment record is read:

  - lims:lastAmendedDate over the section subtree (the latest
    date any fragment of the section was amended), and
  - the section's HistoricalNote, whose last citation is the
    most recent law that amended the section.

Tiers:
  A verified: the last amending citation is an annual statute
     (YYYY, c. N) inside the 2001-2026 corpus, the statute's XML
     is present, and the amending provision the citation names
     (statute s. N) refers in its own text to this section's
     designation and to this Act, by title or by a same-Act
     phrase ("section 264", "de la même loi" style). Where the
     citation names no provision, the weaker whole-statute form
     is used and the row's note says so. A HistoricalNote
     sub-item can be compound; the citation that counts is the
     last segment of the last sub-item.
  B attributed: a last amending citation is identified (any
     form: annual statute failing the text check, revised
     statutes, SOR/DORS for regulations, older statutes) but
     introduction is not verified in the statute's text. The
     reference may be older than that amendment and merely
     carried forward by it; the tier says so. A citing section
     with no amendment note at all is also tier B, attributed
     to the instrument as enacted or made: the reference stands
     in text that was never amended, and no amending law is
     identified.
  C untraced: no citing provision exists to attribute
     (frontmatter site) or the citing section was not found.

Outputs results/f4-traced.csv and results/f4-summary.json.
The traced percentage is stated as tier A alone (verified) and
tiers A+B (attributed or better), per class and overall.
"""
import csv
import json
import os
import re
import sys
import xml.etree.ElementTree as ET

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DATA = os.path.join(ROOT, "src-data", "laws-lois-xml")
GROUP_DIR = {"en-acts": "eng/acts", "en-regs": "eng/regulations",
             "fr-acts": "fra/lois", "fr-regs": "fra/reglements"}
ANNUAL = os.path.join(DATA, "annual-statutes-lois-annuelles")


def load_cache():
    with open(os.path.join(ROOT, "src-data", "cache.json"),
              encoding="utf-8") as f:
        cache = json.load(f)
    idx = {}
    for g, recs in cache.items():
        for r in recs:
            idx[(g, r["chapter"])] = r
    return idx


def section_records(path):
    """(ctx, label) -> {dates: [...], note: str, dup: bool},
    walking the tree exactly as tools/generate.py does."""
    tree = ET.parse(path)
    root = tree.getroot()
    out = {}
    sched = [0]

    def text_of(e):
        return "".join(e.itertext()) if e is not None else ""

    def walk(e, ctx):
        if e.tag == "Schedule":
            sched[0] += 1
            ctx = f"sch{sched[0]}"
        if e.tag == "Section":
            # mirror tools/generate.py: the label is the Section's
            # direct Label child, read with itertext (labels can
            # carry marker elements, e.g. "*372")
            lab = ""
            for c in e:
                if c.tag == "Label":
                    lab = re.sub(r"\s+", " ", text_of(c)).strip()
                    break
            note_items = []
            dates = []
            for d in e.iter():
                if d.tag == "HistoricalNote" and not note_items:
                    subs = [re.sub(r"\s+", " ", text_of(s)).strip()
                            for s in d.iter("HistoricalNoteSubItem")]
                    subs = [s for s in subs if s]
                    if subs:
                        note_items = subs
                    else:
                        note_items = [i.strip() for i in
                                      re.sub(r"\s+", " ", text_of(d))
                                      .split(";") if i.strip()]
                for k, v in d.attrib.items():
                    if k.endswith("lastAmendedDate") and v:
                        dates.append(v)
            # record even an empty label: the generator's site
            # scheme does the same (site "sch9:" exists in the data)
            key = (ctx, lab)
            if key in out:
                out[key]["dup"] = True
            else:
                out[key] = {"dates": dates, "note_items": note_items,
                            "dup": False}
        for c in e:
            walk(c, ctx)

    walk(root, "body")
    return out


_statute_cache = {}


def statute_tree(lang, year, chapter):
    key = (lang, year, chapter)
    if key in _statute_cache:
        return _statute_cache[key]
    suffix = "E" if lang == "en" else "F"
    p = os.path.join(ANNUAL, lang, str(year),
                     f"{year}-c{chapter}_{suffix}.xml")
    if not os.path.exists(p):
        _statute_cache[key] = None
        return None
    try:
        tree = ET.parse(p)
    except ET.ParseError:
        tree = None
    _statute_cache[key] = tree
    return tree


def statute_section_text(tree, sec_label):
    """Text of the annual statute's own section with this label
    (its direct Label child), or None."""
    if tree is None or not sec_label:
        return None
    for e in tree.getroot().iter("Section"):
        for c in e:
            if c.tag == "Label":
                lab = re.sub(r"\s+", " ", "".join(c.itertext())).strip()
                # Some annual statutes print the label with a
                # trailing period ("408."): normalize it away.
                if lab.rstrip(".") == sec_label.rstrip("."):
                    return re.sub(r"\s+", " ", " ".join(e.itertext()))
                break
    return None


def parse_last_citation(note_items):
    """Last HistoricalNote citation -> (citation_text, year, chapter,
    statute_section). A sub-item can itself be compound (several
    citations separated by ";"); the citation that counts is the
    last segment of the last sub-item. Accepts English
    "2001, c. 27, s. 91" and French "2001, ch. 27, art. 91"."""
    if not note_items:
        return "", None, None, None
    segs = [s.strip() for s in note_items[-1].split(";") if s.strip()]
    last = segs[-1] if segs else ""
    # Session-range years ("1968-69, c. 22") record the first
    # year and the chapter; the statute predates the annual
    # corpus either way, so the row lands at tier B.
    m = re.match(r"(\d{4})(?:-\d{2,4})?,\s*(?:c\.|ch\.)\s*(\d+)"
                 r"(?:,\s*(?:s\.|art\.)\s*([\d.]+))?", last)
    if m:
        return last, int(m.group(1)), int(m.group(2)), m.group(3)
    return last, None, None, None


SAME_ACT = {
    "en": ("of that Act", "of the same Act", "that Act is amended",
           "the same Act"),
    "fr": ("de la même loi", "de cette loi", "à la même loi",
           "la même loi"),
}


def designation_pat(label, lang):
    words = (r"(?:section|subsection|paragraph|subparagraph)"
             if lang == "en" else
             r"(?:article|paragraphe|alinéa)")
    return re.compile(words + r"\s+" + re.escape(label) +
                      r"(?=[\s(.,;:»]|$)", re.IGNORECASE)


def statute_check(lang, year, chapter, title, label, statute_section):
    """Tier A test. Preferred form: the citation names the
    amending provision of the statute (S.C. section N); that
    provision's own text must refer to the citing section's
    designation and to this Act (by title or by a same-Act
    phrase: the citation itself, taken from this Act's
    HistoricalNote, already ties that provision to this Act).
    Fallback, when the citation names no provision or the
    provision is not found: the designation must appear within
    4000 characters after a mention of the Act's short title
    in the statute's whole text. Returns (ok, how)."""
    tree = statute_tree(lang, year, chapter)
    if tree is None:
        return False, "statute XML not in corpus"
    pat = designation_pat(label, lang)
    if statute_section:
        sec_text = statute_section_text(tree, statute_section)
        if sec_text is not None:
            if pat.search(sec_text) and (
                    title in sec_text or
                    any(p in sec_text for p in SAME_ACT[lang])):
                return True, (f"verified in the cited amending "
                              f"provision (statute s. {statute_section})")
            return False, ("cited amending provision does not refer "
                           "to this section of this Act")
    text = re.sub(r"\s+", " ", " ".join(tree.getroot().itertext()))
    if title not in text:
        return False, "statute text check failed (Act title not found)"
    starts = [m.start() for m in re.finditer(re.escape(title), text)]
    for m in pat.finditer(text):
        for s in starts:
            if s <= m.start() <= s + 4000:
                return True, ("verified by whole-statute text check "
                              "(citation names no amending provision)")
    return False, ("statute text check failed (no reference to this "
                   "section near the Act's name)")


def main():
    idx = load_cache()
    faults = []  # (fault_class, group, chapter, site, target)
    with open(os.path.join(ROOT, "results", "faults-internal.csv"),
              encoding="utf-8") as f:
        for row in csv.DictReader(f):
            faults.append(("internal", row["group"], row["chapter"],
                           row["site"], row["target"]))
    with open(os.path.join(ROOT, "results", "faults-external.csv"),
              encoding="utf-8") as f:
        for row in csv.DictReader(f):
            # the generator's own breakdown: a target that is not the
            # missing-link marker, the Gazette or the Constitution is
            # a named instrument that is not in the index (202 rows)
            if row["target"] not in ("", "gazette", "const"):
                faults.append(("external", row["group"], row["chapter"],
                               row["site"], row["target"]))
    with open(os.path.join(ROOT, "results", "faults-defRefs.csv"),
              encoding="utf-8") as f:
        for row in csv.DictReader(f):
            faults.append(("defref", row["group"], row["chapter"],
                           row["site"], row["target"]))
    print(f"fault rows to trace: {len(faults)}", file=sys.stderr)

    by_instr = {}
    for flt in faults:
        by_instr.setdefault((flt[1], flt[2]), []).append(flt)
    print(f"instruments to parse: {len(by_instr)}", file=sys.stderr)

    out_rows = []
    for n, ((group, chapter), flts) in enumerate(sorted(by_instr.items())):
        rec = idx.get((group, chapter))
        if rec is None:
            for flt in flts:
                out_rows.append(flt + ("C", "", "", "", "",
                                       "instrument not in cache"))
            continue
        path = os.path.join(DATA, GROUP_DIR[group], rec["file"])
        secs = section_records(path)
        lang = "en" if group.startswith("en") else "fr"
        for flt in flts:
            fclass, _, _, site, target = flt
            if site == "frontmatter" or ":" not in site:
                out_rows.append(flt + ("C", "", "", "", "",
                                       "frontmatter site: no citing "
                                       "provision"))
                continue
            ctx, label = site.split(":", 1)
            srec = secs.get((ctx, label))
            if srec is None:
                out_rows.append(flt + ("C", "", "", "", "",
                                       "citing section not found in "
                                       "the XML walk"))
                continue
            last_date = max(srec["dates"]) if srec["dates"] else ""
            citation, year, chap, stat_sec = parse_last_citation(
                srec["note_items"])
            note = "duplicate section designation; first in document order used" if srec["dup"] else ""
            if not citation:
                # the citing section carries no amendment note: in
                # the LIMS data that means it stands as enacted or
                # made and was never amended, so the reference is
                # attributed to the instrument itself, and the row
                # says plainly that no amending law is identified
                out_rows.append(flt + ("B", last_date,
                                       "(none: citing section never "
                                       "amended)", "", "",
                                       (note + "; " if note else "") +
                                       "no HistoricalNote citation on "
                                       "the citing section: attributed "
                                       "to the instrument as enacted "
                                       "or made"))
                continue
            tier = "B"
            check = ""
            if year is not None and 2001 <= year <= 2026:
                ok, how = statute_check(lang, year, chap, rec["title"],
                                        label, stat_sec)
                if ok:
                    tier = "A"
                check = how
            elif year is not None:
                check = "amending statute outside the 2001-2026 annual corpus"
            out_rows.append(flt + (tier, last_date, citation,
                                   str(year or ""), str(chap or ""),
                                   (note + "; " if note else "") + check))
        if (n + 1) % 200 == 0:
            print(f"  parsed {n + 1}/{len(by_instr)}", file=sys.stderr)

    with open(os.path.join(ROOT, "results", "f4-traced.csv"), "w",
              newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["fault_class", "group", "chapter", "site", "target",
                    "tier", "last_amended_date", "last_amending_citation",
                    "amending_year", "amending_chapter", "note"])
        w.writerows(out_rows)

    summary = {"unit": "F4 fault tracing (citing provision's amendment "
                       "record; tier A verified in the amending Act's "
                       "text, tier B attributed, tier C untraced)",
               "total": len(out_rows), "by_class": {}}
    for fclass in ("internal", "external", "defref"):
        rows = [r for r in out_rows if r[0] == fclass]
        a = sum(1 for r in rows if r[5] == "A")
        b = sum(1 for r in rows if r[5] == "B")
        c = len(rows) - a - b
        summary["by_class"][fclass] = {
            "total": len(rows), "tier_A_verified": a, "tier_B_attributed": b,
            "tier_C_untraced": c,
            "pct_verified": round(100.0 * a / len(rows), 1) if rows else 0,
            "pct_attributed_or_better": round(100.0 * (a + b) / len(rows), 1) if rows else 0}
    a = sum(1 for r in out_rows if r[5] == "A")
    b = sum(1 for r in out_rows if r[5] == "B")
    summary["overall"] = {
        "tier_A_verified": a, "tier_B_attributed": b,
        "tier_C_untraced": len(out_rows) - a - b,
        "pct_verified": round(100.0 * a / len(out_rows), 1),
        "pct_attributed_or_better": round(100.0 * (a + b) / len(out_rows), 1)}
    with open(os.path.join(ROOT, "results", "f4-summary.json"), "w",
              encoding="utf-8") as f:
        json.dump(summary, f, indent=1, ensure_ascii=False)
    print(json.dumps(summary["overall"]))
    for k, v in summary["by_class"].items():
        print(k, v)


if __name__ == "__main__":
    main()
