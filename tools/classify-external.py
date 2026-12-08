#!/usr/bin/env python3
"""F3: finer classification of the kernel-proved external faults
(executable check).

The kernel-proved external check (Gen/ theorems, by decide) lists
30,537 external references that do not resolve to the federal
chapter index, in four classes (results/faults-external.csv):

- missingLink 25,439: the XRefExternal tag carries no `link`
  attribute at all. A tagging gap, not a proved dangling reference.
- gazette 4,354: the link is the literal `gazette` (Canada Gazette,
  outside the statute index by design).
- const 542: the link is the literal `const` (a constitutional
  reference, outside the statute index by design).
- notInIndex 202: the link names a chapter that is not in the
  federal index of the same language.

This tool classifies the rows that can still be classified: the
25,439 missingLink rows and the 202 notInIndex rows (the classified
pool, 25,641 rows). The gazette and const rows pass through
unchanged as gazetteDesign and constDesign. Every one of the
30,537 rows is written to results/f3-external-classified.csv with
its finer class and the id of the rule that fired.

This is an executable check, not a proof. No Lean shards are
generated for this layer, for the same reason none are generated
for duplicates, divergences, F1, or F2. The kernel-proved layer is
not touched: this tool recomputes the external fault rows from the
parse cache with the generator's own canon() and asserts they
equal results/faults-external.csv exactly before it reports
anything, and it asserts that the (site, link) sequence it walks
in each instrument's XML equals the cache's externalRefs for that
instrument, so every citation text is aligned to its fault row by
construction, not by fuzzy matching.

Evidence for a missingLink row is the citation TEXT of the
XRefExternal element (the words the tag wraps: an instrument name
such as "Wildlife Act (British Columbia)"), its `reference-type`
attribute, and, for two rules, the text of the provision that
contains it (the context). Evidence for a notInIndex row is its
link string and the same citation text.

Classes and the mechanical rule for each (applied in the order
listed; the first rule that fires wins, and its id is recorded
per row):

- gazetteDesign / constDesign: the kernel classes gazette and
  const, unchanged. A missingLink row also lands here when its
  text names the Canada Gazette or the First Nations Gazette or
  its reference-type is canada-gazette (rule gazette-text), or
  when its text names the Canadian Charter of Rights and Freedoms
  or a Constitution Act (rule const-text): both are outside the
  Acts/regulations index by design (the Constitution Acts are
  formalised separately in this repo).
- federalActByName (rules title-match and
  chapter-spelling-match): the normalised citation text equals
  the normalised title of an instrument in the same language's
  index (cache titles), with a trailing year or revision suffix
  stripped from both sides before comparing ("Canadian
  Environmental Protection Act" against the title "Canadian
  Environmental Protection Act, 1999"); or, for a notInIndex
  row, the link's canonical form matches an index chapter once
  the other official language's chapter abbreviation is swapped
  in ("C.R.C., ch. 1400" in an English file for the index's
  "C.R.C., c. 1400"). The citation is to a current federal Act
  or regulation; only the tag lacks a working link.
- repealedInstrument: the named instrument is a former federal
  instrument, by one of four rules:
  - tops-match: the normalised name appears in the same
    language's Table of Public Statutes lookup
    (src-data/laws-lois-xml/tops-tdlp/TOPSLookup) under one of
    the three entry forms that evidence a former name (a
    see-reference entry; a stub entry with no statuteid of its
    own, not folded into another Act; or an entry sharing its
    statuteid with a differently-titled current Act), and the
    name is not a current index title. TOPS is Justice
    Canada's table of federal public statutes; such a name is
    a repealed or renamed Act (e.g. "Federal Court Act", now
    the Federal Courts Act; "Navigable Waters Protection
    Act", now the Canadian Navigable Waters Act). Sessional
    amending Acts folded into another Act's entry, and
    sessional Acts with their own statuteid, are deliberately
    excluded: their absence from the consolidation index is
    not evidence of repeal. French TOPS titles are stored
    reversed ("Cris et les Naskapis du Québec, Loi sur les");
    they are un-reversed before matching, and a trailing
    "voir ..." see-reference is stripped.
  - appropriation-form: the text is an appropriation Act
    ("Appropriation Act No. ...", "Loi ... portant affectation
    de crédits"): appropriation Acts are spent once their
    fiscal year passes and are not consolidated chapters.
  - old-revision-link (notInIndex rows only): the link string
    itself is a chapter of an old revision: it matches C.R.C.
    (the 1978 or 1955 Consolidated Regulations of Canada) or
    R.S.C./S.R.C. and that chapter is not in the current index.
  - old-revision-context: the containing provision cites the
    named Act by an old-revision chapter ("chapter 50 of the
    Revised Statutes of Canada, 1952", "chapitre F-10 des
    Statuts revisés du Canada de 1970") or says the Act was
    repealed ("as if it had not been repealed", "abrogée").
  - year-form: the citation text itself ends in an enactment
    year of 1987 or earlier and does not begin with "The"
    (the Saskatchewan sessional form "The Securities Act, 1988"
    is excluded by the "The" guard and by the year bound), and
    no earlier rule matched: a pre-1988 sessional citation form
    for an Act absent from the current index (e.g.
    "Immigration Act, 1976", "Appropriation Act No. 9, 1966").
- provincialStatute: a provincial or territorial statute (or a
  provincial gazette or court-rules document named with its
  province), by one of three rules:
  - province-in-text: the citation text names a province or
    territory (English or French name) or carries a provincial
    revision citation (R.S.O., R.S.B.C., R.S.Q., ...).
  - province-in-context: the containing provision names a
    province or territory, or carries a provincial citation
    form (S.B.C. 2008, c. 36; S.S. 1988-89, c. S-42.2; B.C.
    Reg. 282/2010), and the citation text is an Act/Loi/Code
    name. This is the rule that resolves bare generic names
    such as "Securities Act" and "Oil and Gas Activities Act"
    where the provision itself supplies the jurisdiction.
  - province-url (notInIndex rows only): the link is the URL
    of a provincial court site (sasklawcourts.ca,
    ontariocourts.on.ca, ontariocourtforms.on.ca).
- internationalOrForeign: treaties, foreign statutes, and
  foreign reference sources, by rule treaty-or-foreign-text:
  the text contains a treaty word (convention, treaty, accord,
  traité, protocole) or a foreign-source marker (Code of
  Federal Regulations, Internal Revenue Code, United States
  Code, Federal Register, United States Pharmacopoeia,
  États-Unis), or its reference-type is agreement, or (for
  notInIndex rows) the link is a non-Canadian reference URL
  (xe.com, oanda.com).
- incorporatedStandard (rule standard-type): the element's
  reference-type is `standard`. The XML itself types these as
  standards incorporated by reference (CSA, ISO, ASTM, the
  National Formulary, TLVs and the like); a standard is not in
  the statute index by design. This class is an addition to the
  classes named in the F3 brief: 4,400+ rows carry the type,
  and forcing them into the named classes would misstate them.
- otherFederalInstrument (rules other-type and
  treaty-implementation-act): the element's reference-type is
  `other` or `citation` and no earlier rule matched: a federal
  instrument or publication that is not an Act or regulation
  in the index (the Airworthiness Manual, Canada Air Pilot,
  the National Occupational Classification, court rules, fees
  notices, Copyright Board tariffs), or (notInIndex rows) the
  link is a federal government URL (.gc.ca, canada.ca). The
  treaty-implementation-act rule puts a citation in Act form
  that names a treaty ("Canada-Poland Income Tax Convention
  Act, 1989", "Loi de 1980 sur la Convention Canada-Australie
  en matière d'impôt sur le revenu") here rather than in
  internationalOrForeign: the cited instrument is a Canadian
  sessional Act, which lives in the annual statutes, not in
  the consolidation index and not in the treaty class.
- unclassified: no rule fired. The summary states the aggregate
  reasons (the largest residual texts are bare generic names
  such as "Securities Act" in provisions that name no province,
  the bare word "Code", and former federal Acts whose repeal
  none of the four repealed rules can evidence mechanically).

Outputs:
- results/f3-external-classified.csv: all 30,537 kernel fault
  rows with kernel class, finer class, citation text,
  reference-type, and the rule that fired.
- results/f3-summary.json: counts per class (overall and per
  language), the classified pool and the unclassified remainder
  before and after, per-rule counts, and (when
  results/f3-sample-verdicts.json exists) the hand-judged sample
  accuracy.
- results/f3-sample.csv: a seeded stratified sample of
  classified rows with source context, for hand judging.

Run: python3 tools/classify-external.py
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
FAULTS_CSV = os.path.join(ROOT, "results", "faults-external.csv")
CLASSIFIED_CSV = os.path.join(ROOT, "results", "f3-external-classified.csv")
SUMMARY = os.path.join(ROOT, "results", "f3-summary.json")
SAMPLE_CSV = os.path.join(ROOT, "results", "f3-sample.csv")
VERDICTS = os.path.join(ROOT, "results", "f3-sample-verdicts.json")
TOPS = {"en": os.path.join(XMLROOT, "tops-tdlp", "TOPSLookup", "TOPSlookupEn.xml"),
        "fr": os.path.join(XMLROOT, "tops-tdlp", "TOPSLookup", "TOPSlookupFr.xml")}

SUBDIR = {"en-acts": "eng/acts", "en-regs": "eng/regulations",
          "fr-acts": "fra/lois", "fr-regs": "fra/reglements"}
SAMPLE_SEED = 20261208

CTX_TAGS = {"Paragraph", "Subparagraph", "Clause", "Subclause",
            "Subsection", "Section", "Definition", "MarginalNote",
            "Footnote", "HistoricalNote", "Preamble", "Quotation",
            "EnactingClause", "Heading", "Item", "Provision",
            "LabelledRule", "Schedule", "Regulation"}


def txt(e):
    if e is None:
        return ""
    return " ".join("".join(e.itertext()).split())


def canon(ch):
    """The generator's canonicalisation (tools/generate.py)."""
    c = ch.replace("_", " ").replace("\u2013", "-").strip()
    return re.sub(r"^(SOR|DORS|SI|TR)-", r"\1/", c)


def norm(s):
    s = (s or "").replace("œ", "oe").replace("Œ", "OE") \
                 .replace("æ", "ae").replace("Æ", "AE")
    s = unicodedata.normalize("NFKD", s).encode("ascii", "ignore").decode()
    s = s.lower()
    s = re.sub(r"[^a-z0-9]+", " ", s).strip()
    return re.sub(r"^the ", "", s)


def strip_year(n):
    n = re.sub(r"\s+(19|20)\d\d$", "", n)
    n = re.sub(r"\s+r s c.*$", "", n)
    return n


# ---------------- TOPS titles ----------------

def unreverse_fr(title):
    """French TOPS titles are stored reversed: 'Accès à
    l'information, Loi sur l'' for 'Loi sur l'accès à
    l'information'. Return the forward form, or None."""
    t = title.strip()
    t = re.split(r"\bvoir\b", t)[0].strip().rstrip(",").strip()
    m = re.match(r"^(.*),\s*(Loi\s.*)$", t)
    if not m:
        return t
    head, loi = m.group(1).strip(), m.group(2).strip()
    return f"{loi} {head}"


def tops_titles(lang, current_titles):
    """TOPS names that evidence a repealed or renamed Act. A name
    qualifies by one of three mechanical tests, all read off the
    TOPS lookup entry itself:
    - see-reference: the title carries "see"/"voir", i.e. TOPS
      records the name only as a pointer to another Act;
    - stub entry: the entry has no statuteid of its own and its
      chapter field does not fold it into another Act (no "see"
      in the chapter field), i.e. TOPS keeps no file for it
      because the Act no longer stands under this name (e.g.
      "Public Service Labour Relations Act", "Federal Court
      Act", "Navigable Waters Protection Act"). Entries whose
      chapter field DOES fold them into another Act ("2010,
      c. 8 see Immigration and Refugee Protection Act", the
      Balanced Refugee Reform Act) are sessional amending Acts
      and are excluded: absent from the consolidation index by
      design, repealed or not;
    - shared statuteid: the entry shares its statuteid with a
      differently-titled entry that IS a current index title,
      i.e. TOPS records this name as a former name of a current
      Act (e.g. "Cree-Naskapi (of Quebec) Act", same statuteid
      as "Naskapi and the Cree-Naskapi Commission Act").
    A plain sessional entry with its own statuteid (e.g. the
    Department of Human Resources and Skills Development Act,
    repealed in fact) is NOT evidence either way and is
    excluded; those names fall through to the other rules."""
    root = ET.parse(TOPS[lang]).getroot()
    entries = []
    for st in root.iter("Statute"):
        raw = st.findtext("Title") or ""
        chapter = st.findtext("ChapterNumber") or ""
        is_see = (" see " in raw) or (" voir " in raw)
        if lang == "fr":
            title = unreverse_fr(raw)
        else:
            title = re.split(r"\s+see\s+", raw)[0].strip()
        entries.append({"title": title, "chapter": chapter,
                        "sid": st.get("statuteid") or "", "is_see": is_see})
    by_sid = {}
    for e in entries:
        if e["sid"]:
            by_sid.setdefault(e["sid"], []).append(e)
    former = set()
    for sid, es in by_sid.items():
        norms = {norm(e["title"]) for e in es}
        if len(norms) > 1 and norms & current_titles:
            former |= norms - current_titles
    out = {}
    for e in entries:
        n = norm(e["title"])
        if not n:
            continue
        if e["is_see"] or n in former or (
                not e["sid"] and " see " not in e["chapter"]
                and " voir " not in e["chapter"]):
            out.setdefault(n, e["title"])
            out.setdefault(strip_year(n), e["title"])
    return out


# ---------------- classification rules ----------------

PROVINCES = {
    "en": ["british columbia", "alberta", "saskatchewan", "manitoba",
           "ontario", "quebec", "new brunswick", "nova scotia",
           "prince edward island", "newfoundland", "yukon",
           "northwest territories", "nunavut"],
    "fr": ["colombie britannique", "alberta", "saskatchewan",
           "manitoba", "ontario", "quebec", "nouveau brunswick",
           "nouvelle ecosse", "ile du prince edouard", "terre neuve",
           "yukon", "territoires du nord ouest", "nunavut"],
}
PROV_REVISION = re.compile(
    r"\b(r s o|r s b c|r s a|r s s|r s m|r s q|r s n b|r s n s|"
    r"r s p e i|l r q|c c q)\b")
PROV_CITATION_CTX = re.compile(
    r"(S\.B\.C\.|S\.S\. \d|S\.A\. \d|S\.O\. \d|S\.M\. \d|S\.Q\. \d|"
    r"B\.C\. Reg\.|R\.S\.O\.|R\.S\.B\.C\.|R\.S\.S\.|R\.S\.A\.|"
    r"R\.S\.M\.|R\.S\.Q\.|C\.C\.S\.M\.|L\.R\.Q\.|c\. S-\d)")
TREATY_WORD = re.compile(r"\b(convention|treaty|accord|traite|protocole|protocol|agreement)\b")
FOREIGN_MARKERS = ["code of federal regulations", "internal revenue code",
                   "united states code", "federal register",
                   "united states pharmacopoeia", "united states",
                   "etats unis", "treasury regulations", "covenant",
                   "iaea", "general agreement on tariffs", "oecd", "ocde",
                   "international civil aviation organization",
                   "international conference", "conference internationale",
                   "european joint aviation",
                   "harmonized tariff schedule of the united states"]
STANDARD_TEXT_MARKERS = ["threshold limit values", "national formulary",
                         "performance standards", "recommended practice"]
PROVINCE_CONSTITUTION = {"saskatchewan act", "loi sur la saskatchewan",
                         "alberta act", "loi sur l alberta",
                         "manitoba act", "loi sur le manitoba"}
INSTRUMENT_WORD = re.compile(
    r"\b(act|loi|code|gazette|rules|regles|reglement|statute|charter|charte|"
    r"arrêté|arrete|décret|decret|order|tariff|tarif)\b")
OLD_REVISION_CTX = re.compile(
    r"(Revised Statutes of Canada|Statuts revisés du Canada|"
    r"R\.S\.C\.|S\.R\.C\.)[^.;]{0,60}(19[0-8]\d|1952|1970)|"
    r"chapter \d+ of the Revised Statutes|chapitre [A-Z]-\d+ des Statuts revisés")
REPEALED_CTX = re.compile(r"\b(repealed|abrogée|abrogé)\b")
GAZETTE_TEXTS = {"canada gazette", "gazette du canada",
                 "first nations gazette", "gazette des premieres nations"}
PROV_URL_DOMAINS = ("sasklawcourts.ca", "ontariocourts.on.ca",
                    "ontariocourtforms.on.ca")
FOREIGN_URL_DOMAINS = ("xe.com", "oanda.com")


def province_in(text_norm, lang):
    return any(p in text_norm for p in PROVINCES[lang])


def classify(row, titles, titles_stripped, tops, chpos):
    """row: dict with group, chapter, site, target, text, reftype,
    context. Returns (finer class, rule id)."""
    lang = row["group"][:2]
    link = row["target"]
    text = row["text"] or ""
    n = norm(text.rstrip("."))
    ctx = row["context"] or ""
    ctx_n = norm(ctx)
    reftype = row["reftype"] or ""

    if link == "gazette":
        return "gazetteDesign", "kernel-gazette"
    if link == "const":
        return "constDesign", "kernel-const"

    if link != "":
        # notInIndex rows: the link names something outside the index.
        if re.match(r"^(https?://|www\.)", link):
            if "gazette.gc.ca" in link:
                return "gazetteDesign", "url-gazette"
            if any(d in link for d in PROV_URL_DOMAINS):
                return "provincialStatute", "province-url"
            if any(d in link for d in FOREIGN_URL_DOMAINS):
                return "internationalOrForeign", "url-foreign"
            return "otherFederalInstrument", "url-federal"
        if n and (n in titles[lang] or strip_year(n) in titles_stripped[lang]):
            return "federalActByName", "title-match"
        cl = canon(link)
        alts = {cl.replace(", ch. ", ", c. "), cl.replace(", c. ", ", ch. ")}
        if any(a != cl and a in chpos[lang] for a in alts):
            return "federalActByName", "chapter-spelling-match"
        if re.search(r"C\.R\.C\.|R\.S\.C\.|S\.R\.C\.", link.replace("_", " ")):
            return "repealedInstrument", "old-revision-link"
        if n and n in tops[lang]:
            return "repealedInstrument", "tops-match"
        return "unclassified", "no-rule"

    # missingLink rows: the evidence is the citation text.
    if reftype == "canada-gazette" or n in GAZETTE_TEXTS or n == "gazette":
        return "gazetteDesign", "gazette-text"
    if ("charter of rights and freedoms" in n
            or "charte canadienne des droits et libertes" in n
            or n.startswith("constitution act")
            or n.startswith("canada act")
            or n.startswith("british north america act")
            or "amerique du nord britannique" in n
            or n.startswith("loi constitutionnelle")
            or n in PROVINCE_CONSTITUTION):
        return "constDesign", "const-text"
    if n == "royal gazette":
        return "provincialStatute", "province-in-text"
    if n and (n in titles[lang] or strip_year(n) in titles_stripped[lang]):
        return "federalActByName", "title-match"
    if n and n in tops[lang]:
        return "repealedInstrument", "tops-match"
    if "portant affectation de credits" in n or "loi de credits" in n \
            or n.startswith("appropriation act"):
        return "repealedInstrument", "appropriation-form"
    if (province_in(n, lang) or PROV_REVISION.search(n)) \
            and INSTRUMENT_WORD.search(n):
        return "provincialStatute", "province-in-text"
    if reftype == "standard":
        return "incorporatedStandard", "standard-type"
    if TREATY_WORD.search(n) and (
            re.search(r"\bAct\b", text, re.IGNORECASE)
            or text.startswith("Loi de ")
            or "loi de mise en oeuvre" in n or text.startswith("An Act")):
        return "otherFederalInstrument", "treaty-implementation-act"
    if any(m in n for m in FOREIGN_MARKERS) or TREATY_WORD.search(n) \
            or reftype == "agreement":
        return "internationalOrForeign", "treaty-or-foreign-text"
    if ("act" in n or "loi" in n or "code" in n or "rules" in n
            or "regles" in n) and (
            province_in(ctx_n, lang) or PROV_CITATION_CTX.search(ctx)):
        return "provincialStatute", "province-in-context"
    if reftype in ("act", "regulation") and (
            OLD_REVISION_CTX.search(ctx) or REPEALED_CTX.search(ctx_n)):
        return "repealedInstrument", "old-revision-context"
    if reftype == "act" and not text.startswith("The ") and (
            re.search(r"(1[0-8]\d\d|19[0-8][0-7])\s*$", text.rstrip("."))
            or re.match(r"Loi de (1[0-8]\d\d|19[0-8][0-7])\b", text)) \
            and not any(m in n or m in ctx_n for m in FOREIGN_MARKERS):
        return "repealedInstrument", "year-form"
    if reftype in ("other", "citation"):
        if n.startswith(("national instrument", "multilateral instrument",
                         "instrument national", "norme canadienne")):
            return "provincialStatute", "securities-instrument"
        if any(m in n for m in STANDARD_TEXT_MARKERS):
            return "incorporatedStandard", "standard-text"
        if (re.search(r"\b(SAE|ASTM|ISO|IEC|IMO|ULC|NFPA|AREMA)\b", ctx)
                or "electrotechnique" in ctx_n) and (
                "standard" in ctx_n or "norme" in ctx_n
                or "recommended practice" in ctx_n
                or "pratique recommandee" in ctx_n):
            return "incorporatedStandard", "standard-in-context"
        if any(m in ctx_n for m in FOREIGN_MARKERS):
            return "internationalOrForeign", "foreign-in-context"
        return "otherFederalInstrument", "other-type"
    return "unclassified", "no-rule"


# ---------------- XML walk (generator-identical sites) ----------------

def walk_refs(path):
    root = ET.parse(path).getroot()
    out = []
    sched = [0]

    def walk(e, ctx, cur_site, stack):
        if e.tag == "Schedule":
            sched[0] += 1
            ctx = f"sch{sched[0]}"
        if e.tag == "Section":
            lab = ""
            for c in e:
                if c.tag == "Label":
                    lab = txt(c)
                    break
            cur_site = f"{ctx}:{lab}"
        if e.tag == "XRefExternal":
            context = ""
            for anc in reversed(stack):
                if anc.tag in CTX_TAGS:
                    t = txt(anc)
                    if len(t) > len(txt(e)) + 10:
                        context = t
                        break
            if not context:
                for anc in reversed(stack):
                    t = txt(anc)
                    if len(t) > len(txt(e)) + 30:
                        context = t
                        break
            out.append([cur_site, e.get("link") or "", txt(e),
                        e.get("reference-type") or "", context[:600]])
        for c in e:
            walk(c, ctx, cur_site, stack + [e])

    walk(root, "body", "frontmatter", [])
    return out


def kernel_class(target):
    if target == "":
        return "missingLink"
    if target in ("gazette", "const"):
        return target
    return "notInIndex"


def main():
    with open(CACHE) as f:
        cache = json.load(f)
    with open(FAULTS_CSV, newline="") as f:
        fault_rows = list(csv.DictReader(f))

    # Index titles per language, from the cache.
    titles, titles_stripped = {}, {}
    chapters = {}
    for lang in ("en", "fr"):
        t, ts, ch = {}, {}, []
        for g in (f"{lang}-acts", f"{lang}-regs"):
            for r in cache[g]:
                t[norm(r["title"])] = r["chapter"]
                ts.setdefault(strip_year(norm(r["title"])), r["chapter"])
                ch.append(r["chapter"])
        titles[lang], titles_stripped[lang], chapters[lang] = t, ts, ch
    chpos = {lang: {canon(c): i for i, c in enumerate(chapters[lang])}
             for lang in ("en", "fr")}
    tops = {lang: tops_titles(lang, set(titles[lang]) | set(titles_stripped[lang]))
            for lang in ("en", "fr")}

    # Assert the kernel fault file recomputes exactly from the cache.
    recomputed = []
    for gname in ("en-acts", "en-regs", "fr-acts", "fr-regs"):
        lang = gname[:2]
        for rec in cache[gname]:
            for site, link in rec["externalRefs"]:
                if canon(link) not in chpos[lang]:
                    recomputed.append({"group": gname, "chapter": rec["chapter"],
                                       "site": site, "target": link})
    assert recomputed == fault_rows, \
        "recomputed external faults do not match faults-external.csv"
    print("recomputed faults-external.csv from cache: exact match",
          file=sys.stderr)

    # Align citation text: walk the XML of every instrument that has
    # a fault row; assert the (site, link) sequence equals the cache.
    by_inst = {}
    for i, r in enumerate(fault_rows):
        by_inst.setdefault((r["group"], r["chapter"]), []).append(i)
    aligned = {}
    for (gname, chapter), idxs in by_inst.items():
        rec = next(r for r in cache[gname] if r["chapter"] == chapter)
        refs = walk_refs(os.path.join(XMLROOT, SUBDIR[gname], rec["file"]))
        assert [r[:2] for r in refs] == [[s, l] for s, l in rec["externalRefs"]], \
            f"XML walk does not match cache externalRefs for {gname} {chapter}"
        lang = gname[:2]
        faults = [r for r in refs if canon(r[1]) not in chpos[lang]]
        assert len(faults) == len(idxs), f"fault count mismatch {gname} {chapter}"
        for i, fr in zip(idxs, faults):
            aligned[i] = {"text": fr[2], "reftype": fr[3], "context": fr[4]}
    print(f"aligned citation text for {len(aligned)} fault rows "
          f"across {len(by_inst)} instruments", file=sys.stderr)

    # Classify every row.
    out_rows = []
    for i, r in enumerate(fault_rows):
        a = aligned[i]
        row = dict(r, text=a["text"], reftype=a["reftype"], context=a["context"])
        cls, rule = classify(row, titles, titles_stripped, tops, chpos)
        out_rows.append({"group": r["group"], "chapter": r["chapter"],
                         "site": r["site"], "target": r["target"],
                         "kernel_class": kernel_class(r["target"]),
                         "f3_class": cls, "rule": rule,
                         "reftype": a["reftype"], "text": a["text"],
                         "context": a["context"]})
    with open(CLASSIFIED_CSV, "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=["group", "chapter", "site", "target",
                                          "kernel_class", "f3_class", "rule",
                                          "reftype", "text", "context"])
        w.writeheader()
        for r in out_rows:
            w.writerow({k: r[k] for k in w.fieldnames})

    # Seeded stratified sample for hand judging.
    rng = random.Random(SAMPLE_SEED)
    pool = [r for r in out_rows if r["kernel_class"] in ("missingLink", "notInIndex")]
    by_class = {}
    for r in pool:
        if r["f3_class"] != "unclassified":
            by_class.setdefault(r["f3_class"], []).append(r)
    sample = []
    for cls, rs in sorted(by_class.items()):
        k = min(len(rs), max(12, round(160 * len(rs) / len(pool))))
        sample += rng.sample(rs, k)
    with open(SAMPLE_CSV, "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=["sample_id", "group", "chapter", "site",
                                          "target", "kernel_class", "f3_class",
                                          "rule", "reftype", "text", "context"])
        w.writeheader()
        for j, r in enumerate(sorted(sample, key=lambda r: r["f3_class"]), 1):
            w.writerow({"sample_id": f"F3-S{j:03d}", **{k: r[k] for k in
                        ("group", "chapter", "site", "target", "kernel_class",
                         "f3_class", "rule", "reftype", "text", "context")}})

    # Summary.
    def counts(rs, key):
        d = {}
        for r in rs:
            d[r[key]] = d.get(r[key], 0) + 1
        return dict(sorted(d.items(), key=lambda kv: -kv[1]))

    before = len(pool)
    after = sum(1 for r in pool if r["f3_class"] == "unclassified")
    summary = {
        "unit": "F3 external fault classification (executable check, "
                "tools/classify-external.py)",
        "layer": "executable check over kernel-proved rows; Gen/, CaLaw/ and "
                 "results/faults-external.csv untouched",
        "kernel_rows_total": len(out_rows),
        "kernel_classes": counts(out_rows, "kernel_class"),
        "classified_pool": {
            "definition": "missingLink + notInIndex rows of "
                          "results/faults-external.csv",
            "rows": before,
            "missingLink": sum(1 for r in pool if r["kernel_class"] == "missingLink"),
            "notInIndex": sum(1 for r in pool if r["kernel_class"] == "notInIndex"),
        },
        "passthrough": {
            "gazetteDesign_from_kernel_gazette": sum(
                1 for r in out_rows if r["rule"] == "kernel-gazette"),
            "constDesign_from_kernel_const": sum(
                1 for r in out_rows if r["rule"] == "kernel-const"),
        },
        "by_class": counts(out_rows, "f3_class"),
        "by_class_pool_only": counts(pool, "f3_class"),
        "by_class_per_language": {
            lang: counts([r for r in out_rows if r["group"].startswith(lang)],
                         "f3_class")
            for lang in ("en", "fr")},
        "by_rule": counts(out_rows, "rule"),
        "unclassified_remainder": {"before": before, "after": after},
        "unclassified_top_texts": [
            [t, c] for t, c in __import__("collections").Counter(
                r["text"] for r in pool if r["f3_class"] == "unclassified"
            ).most_common(20)],
        "sample": {"seed": SAMPLE_SEED, "size": len(sample),
                   "file": "results/f3-sample.csv",
                   "by_class": counts(sample, "f3_class")},
    }
    if os.path.exists(VERDICTS):
        with open(VERDICTS) as f:
            v = json.load(f)
        judged = v.get("judged", [])
        if judged:
            right = sum(1 for j in judged if j["verdict"] == "right")
            per = {}
            for j in judged:
                p = per.setdefault(j["f3_class"], {"judged": 0, "right": 0})
                p["judged"] += 1
                p["right"] += 1 if j["verdict"] == "right" else 0
            for p in per.values():
                p["accuracy"] = p["right"] / p["judged"]
            summary["sample"]["judged"] = len(judged)
            summary["sample"]["right"] = right
            summary["sample"]["accuracy"] = right / len(judged)
            summary["sample"]["per_class"] = per
            summary["sample"]["verdicts_file"] = "results/f3-sample-verdicts.json"
    with open(SUMMARY, "w") as f:
        json.dump(summary, f, indent=1, ensure_ascii=False)
    print(json.dumps({"by_class": summary["by_class"],
                      "unclassified": {"before": before, "after": after},
                      "sample_size": len(sample)}, indent=1), file=sys.stderr)


if __name__ == "__main__":
    main()
