#!/usr/bin/env python3
"""F1: finder for plain-text (untagged) references in the law text.

The kernel-proved checks in this repo cover only tagged references
(XRefInternal, XRefExternal, DefinitionRef elements in the Justice
Canada LIMS XML). Statutes also cite provisions in untagged words:
"section 12 of the Criminal Code", "subsection 5(2)", French
"article 12 du Code criminel", "paragraphe 5(2)". This finder scans
the text of every instrument for those citation patterns.

Method notes (the honesty rules of this repo apply):

- Text inside XRefInternal and DefinitionRef elements is EXCLUDED:
  an XRefInternal carries the designation itself ("15", "487.018"),
  so those citations are the tagged ones, already checked.
  XRefExternal elements carry only the instrument NAME ("Criminal
  Code"), never a designation, so their text is KEPT: the
  designation words around the name are plain text, and the
  section-level claim is exactly what this finder checks. Text
  inside HistoricalNote elements is excluded: historical notes
  cite amending instruments, not the provision structure this
  check resolves against.
- Only full-word designators are matched ("section", "subsection",
  "paragraph", "subparagraph", "clause", "subclause"; French
  "article", "paragraphe", "alinéa", "sous-alinéa"). Abbreviations
  ("s. 12", "art. 12") are not matched.
- A bare designation ("subsection 5(2)") resolves to the source
  instrument. A named form ("section 12 of the Criminal Code",
  "article 12 du Code criminel") resolves to the named instrument,
  matched by normalized title against the same language's chapter
  index, the same index tools/generate.py builds. A named citation
  whose instrument cannot be resolved is "unresolved", never a
  fault.
- Generic name phrases are anaphoric and are NOT resolved to the
  source instrument: "section 165 of the Act" in a regulation
  means the enabling Act, "section 208 of that Act" means an Act
  mentioned earlier, and a schedule's "the Act is amended" means
  the Act the schedule amends. Only the proximal self-references
  "of this Act" and "de la présente loi" (and its forms) resolve
  to the source instrument. The rest are "unresolved".
- Bare citations in front matter are left unresolved. Front
  matter is preambles, order-in-council recitals, treaty and
  agreement texts, and forms: a bare "paragraph 4" or "article
  287" there denotes a paragraph or article of the document the
  front matter reproduces, not a section of this instrument, and
  a bare "section 36" there can even be a land-survey section.
- French subdivision idioms are read as what they are:
  "l'article 5, paragraphe 4" and "les paragraphes 2 et 4 de
  l'article 21" cite subdivisions OF article 21 / article 5, so
  the target section is the article number. The same for English
  "paragraph 4 of section 5". "Paragraph 4 of Article 10.12" (a
  treaty article) is left unresolved.
- "Section 12 of Schedule III to the Pension Benefits Standards
  Regulations, 1985" resolves to the instrument named after the
  schedule; a schedule citation with no instrument named is
  unresolved. A fault is only a resolved citation whose target section
  label does not exist in the target instrument (flat label list,
  any part or schedule context: the same semantics as the internal
  tagged check in tools/generate.py).
- This is an executable check layer, like duplicate designations
  and EN/FR divergences. No Lean shards are generated for it.

Outputs:
  results/f1-plaintext-refs.csv    every found citation
  results/f1-plaintext-faults.csv  resolved citations, missing target
  results/f1-precision-sample.csv  stratified random sample with
                                   context, for hand precision judging
  results/f1-summary.json          counts by class

Usage:
  python3 tools/find-plaintext-refs.py scan     # full scan + sample
  python3 tools/find-plaintext-refs.py judge    # merge the hand
        judgments in results/f1-precision-verdicts.json into the
        sample file and the summary, and state the outcome

Precision judging rule (applied by hand to every sample item):
a found citation is a TRUE POSITIVE when (a) the matched words
really cite the recorded designation, and (b) the record asserts
no wrong target: an ok/fault row must point at the instrument
and section the text points to, and an unresolved row must be
one whose citation phrase does not itself determine a resolvable
target (anaphoric "that Act", generic "the Act" in a regulation,
treaties, provincial statutes, former titles all qualify).
"""
import argparse, csv, json, os, random, re, sys, unicodedata
import xml.etree.ElementTree as ET

SKIP_TAGS = {"XRefInternal", "DefinitionRef", "HistoricalNote"}
WALK_SKIP_TAGS = SKIP_TAGS | {"XRefExternal"}
LAYOUT = {
    "en-acts": "eng/acts", "en-regs": "eng/regulations",
    "fr-acts": "fra/lois", "fr-regs": "fra/reglements",
}
SAMPLE_SEED = 20261208
SAMPLE_PER_STRATUM = 60  # 4 strata (EN/FR x bare/named) -> up to 240

NUM = r"\d+(?:\.\d+)?"
# a parenthetical subdivision: (1), (a), (i), (1.1), (3.02); not a
# gloss like (examen). A single trailing letter is allowed for the
# French form "83.05(9)b" and for footnote letters flattened into
# the text ("11.1(2)a").
PAREN = r"\((?:\d[0-9A-Za-z.]*|[A-Za-z]|[ivxIVX]+[0-9A-Za-z.]*)\)"
TAIL = r"(?:\s*" + PAREN + r"[a-z]?)*"
DESIG = NUM + TAIL
# list items after the first designation: a full designation, or a
# bare parenthetical / letter fragment continuing the previous one
# ("sections 12, 13 and 14", "subsection 7.1(2) or (3)",
# "alinéas 26a), e) et f)", "paragraphs 522.08(1)(a) to (f)")
FRAG = r"(?:" + PAREN + r"[a-z]?|[a-z]\)|[ivx]+\))"
ITEM = r"(?:" + DESIG + r"|" + FRAG + r")"
CONJ = r"(?:,|\band\b|\bor\b|\bto\b|\bet\b|\bou\b|\bà\b)"
# full designations in a list need a conjunction; fragments attach
# directly ("alinéas 26a), e) et f)", "subsection 7.1(2) or (3)")
REST = r"(?:\s*" + CONJ + r"\s*" + ITEM + r"|\s*" + FRAG + r")*"

EN_SING = ["section", "subsection", "paragraph", "subparagraph",
           "clause", "subclause"]
EN_PLUR = ["sections", "subsections", "paragraphs", "subparagraphs",
           "clauses", "subclauses"]
FR_SING = ["article", "paragraphe", "alinéa", "sous-alinéa"]
FR_PLUR = ["articles", "paragraphes", "alinéas", "sous-alinéas"]

def designator_re(words):
    return "(?:" + "|".join(re.escape(w) for w in words) + ")"

EN_RE = re.compile(
    r"\b(?P<des>" + designator_re(EN_PLUR + EN_SING) + r")\s+"
    r"(?P<d1>" + DESIG + r")"
    r"(?P<rest>" + REST + r")",
    re.IGNORECASE)
FR_RE = re.compile(
    r"\b(?P<des>" + designator_re(FR_PLUR + FR_SING) + r")\s+"
    r"(?P<d1>" + DESIG + r")"
    r"(?P<rest>" + REST + r")",
    re.IGNORECASE)
ITEM_FIND = re.compile(ITEM)
FRAG_FIND = re.compile(FRAG)

EN_OF = re.compile(r"\s*of\s+(the|this|that)\s+", re.IGNORECASE)
FR_DE = re.compile(
    r"\s*(?:de\s+la\s+|du\s+|des\s+|de\s+cette\s+|de\s+ce\s+|"
    r"de\s+cet\s+|de\s+l['’])", re.IGNORECASE)
# words that end a candidate instrument name when they appear as a
# token: a title never contains them in these positions
NAME_STOPWORDS = {"as", "where", "when", "if", "unless", "before",
                  "after", "pursuant", "under", "in", "on", "for",
                  "to", "dans", "pour", "sous", "selon", "lorsque",
                  "si", "qui", "that", "which", "with"}
EN_BARE_NAMES = {"act", "code", "this act", "that act", "this code",
                 "that code", "regulation", "regulations", "order"}
FR_BARE_MARKERS = ("présente loi", "présent code", "même loi",
                   "même code", "cette loi", "ce code", "ladite loi",
                   "présent règlement", "présent décret",
                   "présent arrêté", "même règlement")

def norm_title(s):
    s = unicodedata.normalize("NFC", s or "")
    s = s.replace("(", " ").replace(")", " ")
    s = " ".join(s.split()).strip().rstrip(".").lower()
    s = re.sub(r",\s*\d{4}$", "", s)  # "Regulations, 1985" suffix
    if s.startswith("the "):
        s = s[4:]
    return s

def strip_accents(s):
    return "".join(c for c in unicodedata.normalize("NFD", s)
                   if unicodedata.category(c) != "Mn")

def clean_text(e):
    """Text of an element with tagged-reference subtrees removed."""
    if e.tag in SKIP_TAGS:
        return ""
    parts = [e.text or ""]
    for c in e:
        parts.append(clean_text(c))
        parts.append(c.tail or "")
    return "".join(parts)

def block_text(e):
    # "*" in the XML text is a footnote marker flattened into the
    # words ("137.1(3)* et 157(1)** du Code..."); it is not text.
    t = clean_text(e).replace("*", "")
    # French typography writes a paragraph letter as "a)" where
    # English writes "(a)": "l'alinéa 23(1)a)(i)" is 23(1)(a)(i),
    # "l'alinéa 26a)" is 26(a). Normalize before matching.
    t = re.sub(r"(?<=[\d\)])([a-z])\)", r"(\1)", t)
    return " ".join(t.split())

SKIP_EN = re.compile(
    r"\s+(?:(?:and|or)\s+)?(?:Division|Part|Schedule|Chapter)\s+[\w.]+\s+"
    r"(?:of\s+(?:Part|Division|Schedule|Chapter)\s+[\w.]+\s+)?",
    re.IGNORECASE)
SKIP_FR = re.compile(
    r"\s+(?:(?:et|ou)\s+)?(?:de\s+la\s+|du\s+)?"
    r"(?:division|partie|annexe|chapitre)\s+[\w.]+\s+"
    r"(?:(?:de\s+la\s+|du\s+)(?:partie|division|annexe|chapitre)\s+[\w.]+\s+)?",
    re.IGNORECASE)

def extract_name(text, pos, lang):
    """After a designation, look for 'of the <Name>' / 'de la <Name>'.
    Returns (candidate name or None, article word). The candidate is
    a token run of at most 16 tokens, cut at punctuation and at
    sentence words; resolution against the title index (longest
    prefix match) happens later, in resolve_name. A structural
    segment may intervene first: "sections 212.1 and 218.1 and
    Division IV.1 of Part IX of the Act" names the Act after the
    Division and Part segments, so those are skipped."""
    conn = EN_OF if lang == "en" else FR_DE
    skip = SKIP_EN if lang == "en" else SKIP_FR
    p = pos
    for _ in range(2):
        ms = skip.match(text, p)
        if ms and (conn.match(text, ms.end()) or skip.match(text, ms.end())):
            p = ms.end()
        else:
            break
    m = conn.match(text, p)
    if not m:
        return None, ""
    article = (m.group(1) or "").lower() if lang == "en" else ""
    tokens = text[m.end():].split()
    cand = []
    for i, tok in enumerate(tokens[:16]):
        bare_tok = tok.strip(",;().")
        low = bare_tok.lower()
        if low in NAME_STOPWORDS:
            break
        if low in ("or", "ou"):
            break
        if low in ("and", "et") and i + 1 < len(tokens):
            nxt = tokens[i + 1].strip(",;()").lower()
            if tokens[i + 1][:1].islower() and nxt not in (
                    "la", "le", "les", "the", "de", "des", "du",
                    "sur", "of", "l’", "l'"):
                break
        if bare_tok:
            cand.append(bare_tok)
        if tok.endswith((",", ";")):
            break
        if tok.endswith(")") and not tok.startswith("("):
            break
        if tok.endswith(".") and len(bare_tok) > 2:
            break
    while cand and cand[-1].lower() in ("of", "de", "the", "la", "le",
                                        "les", "des", "du", "sur"):
        cand.pop()
    name = " ".join(cand).strip()
    if not name:
        return None, article
    # "subsection 127(11.6) du paragraphe 127(11.5)": a candidate
    # starting with a designator word is not an instrument name
    if cand[0].lower().strip("’'") in (
            "section", "sections", "subsection", "subsections",
            "paragraph", "paragraphs", "article", "articles",
            "paragraphe", "paragraphes", "alinéa", "alinéas",
            "clause", "clauses"):
        return None, article
    return name, article

def is_generic_name(name, lang):
    """True when the candidate name is a generic instrument word
    ("Act", "Act is replaced by the following:", "Loi", "présente
    loi") rather than a proper title. Generic names are anaphoric:
    they point at an instrument identified elsewhere in the text
    (the enabling Act of a regulation, the Act a schedule amends,
    a previously mentioned Act), so the finder cannot resolve them
    from the phrase alone."""
    low = norm_title(name)
    if lang == "en":
        if low in EN_BARE_NAMES:
            return True
        toks = low.split()
        return bool(toks) and toks[0] in ("act", "code")
    if low in ("loi", "code", "règlement"):
        return True
    if any(mk in low for mk in FR_BARE_MARKERS):
        return True
    toks = low.split()
    return bool(toks) and toks[0] in ("loi", "code", "règlement")

def is_proximal_self(name, article, lang):
    """True when a generic name unambiguously means THIS instrument:
    English "of this Act" (article 'this'), French "la présente loi"
    and its forms. "of the Act", "of that Act", "la même loi" are
    anaphoric and stay unresolved."""
    if lang == "en":
        return article == "this"
    low = norm_title(name)
    return "présent" in low

PARA_DES = {"paragraph", "paragraphs", "paragraphe", "paragraphes",
            "alinéa", "alinéas", "sous-alinéa", "sous-alinéas"}
SCHED_EN = re.compile(r"\s+of\s+(?:the\s+)?Schedule\s+([\w.]+)", re.IGNORECASE)
SCHED_FR = re.compile(r"\s+de\s+l['’]annexe\s+([\w.]+)", re.IGNORECASE)
ART_EN = re.compile(r"\s+of\s+Article\s+([\d.]+|[IVX]+)")
SEC_EN = re.compile(r"\s+of\s+section\s+(\d+(?:\.\d+)?)", re.IGNORECASE)
ART_FR = re.compile(r"\s+de\s+l['’]article\s+(\d+(?:\.\d+)?)", re.IGNORECASE)
ART_FR_PREFIX = re.compile(r"articles?\s+(\d+(?:\.\d+)?)\s*,\s*$", re.IGNORECASE)

def merge_desig(prev, item):
    """A bare parenthetical or letter fragment continues the
    previous designation: "7.1(2) or (3)" -> "7.1(3)";
    "alinéas 26a), e)" -> "26(e)"; "149(5)(a)(i) to (ix)" ->
    "149(5)(a)(ix)"."""
    frag = item if item.startswith("(") else "(" + item
    if "(" in prev:
        return prev[:prev.rindex("(")] + frag
    lead = re.match(NUM, prev).group(0)
    return lead + frag

def lead_of(desig, new_lead):
    return re.sub(r"^\d+(?:\.\d+)?", new_lead, desig, count=1)

LIST_GAP = re.compile(
    r"^[\s,;()]*((?:et|ou|and|or)\s+)?"
    r"((?:du|des|de\s+la|de\s+l['’]|of\s+the)\s+)?[\s,;()]*$",
    re.IGNORECASE)

def scan_block(text, lang):
    """Yield (designator, [(cited_text, target_lead)], name or None,
    article, match_start, match_end) for each citation in one text
    block. cited_text is the designation as written; target_lead is
    the section number it is checked against (they differ for the
    subdivision-of-article idioms)."""
    found = []
    for tup in _scan_block_raw(text, lang):
        found.append(tup)
    # list-name inheritance: in "section 8, subsections 12(6) and
    # 57(3), paragraphs 63(1)(b) and 64(a) ... of the Act", the
    # name phrase sits after the last list item but governs the
    # whole list. Matches joined only by list punctuation form a
    # group; a plain name found on the group's last match is
    # inherited by the group's earlier unnamed matches.
    groups, cur = [], []
    for tup in found:
        if cur:
            prev = cur[-1]
            gap = text[prev[5]:tup[4]]
            if not prev[6] and not tup[6] and len(gap) <= 14 \
                    and LIST_GAP.match(gap):
                cur.append(tup)
                continue
            groups.append(cur)
            cur = [tup]
        else:
            cur = [tup]
    if cur:
        groups.append(cur)
    for g in groups:
        donor = None
        for tup in g:
            if tup[2]:
                donor = tup
        if donor:
            for tup in g:
                if tup is not donor and not tup[2]:
                    tup[2] = donor[2]
                    tup[3] = donor[3]
        for tup in g:
            yield (tup[0], tup[1], tup[2], tup[3], tup[4], tup[5])

def _scan_block_raw(text, lang):
    """Yield [designator, items, name, article, start, end, barrier]
    lists for each citation in one text block. barrier marks the
    special-idiom entries (article overrides, schedule forms),
    which neither give nor receive list-name inheritance."""
    rx = EN_RE if lang == "en" else FR_RE
    for m in rx.finditer(text):
        items = [(m.group("d1"), re.match(NUM, m.group("d1")).group(0))]
        base = m.group("d1")
        for dm in ITEM_FIND.finditer(m.group("rest") or ""):
            item = dm.group(0)
            if re.match(r"\d", item):
                items.append((item, re.match(NUM, item).group(0)))
                base = item
            else:
                merged = merge_desig(base, item)
                items.append((merged, re.match(NUM, merged).group(0)))
        des = m.group("des").lower()
        # a stray ")" can belong to the designation typography
        # (French "l'alinéa 11(2)a) de la Loi"); step over it
        pos = m.end()
        if text[pos:pos + 1] == ")":
            pos += 1
        suffix = text[pos:pos + 60]
        name, article = None, ""
        # subdivision-of-article / of-section idioms: the target
        # section is the article or section named around the list
        override = None
        conv_after = False
        if lang == "fr" and des in PARA_DES:
            mp = ART_FR_PREFIX.search(text[max(0, m.start() - 25):m.start()])
            ms = ART_FR.match(suffix)
            if mp:
                override = mp.group(1)
            elif ms:
                if re.search(r"Convention|Accord|traité",
                             suffix[ms.end():ms.end() + 40], re.IGNORECASE):
                    conv_after = True
                else:
                    override = ms.group(1)
        elif lang == "en" and des in PARA_DES:
            ms = SEC_EN.match(suffix)
            if ms:
                override = ms.group(1)
        if override:
            items = [(c, override) for c, _ in items]
            yield [m.group("des"), items, None, "", m.start(), m.end(), True]
            continue
        if conv_after:
            yield [m.group("des"), items, "Convention", "",
                   m.start(), m.end(), True]
            continue
        # treaty article: "paragraph 4 of Article 10.12 of the ..."
        if lang == "en":
            ma = ART_EN.match(suffix)
            if ma:
                yield [m.group("des"), items, "Article " + ma.group(1),
                       "", m.start(), m.end(), True]
                continue
        # schedule forms: "section 12 of Schedule III to the X Act"
        msched = (SCHED_EN if lang == "en" else SCHED_FR).match(text, pos)
        if msched:
            after = text[msched.end():msched.end() + 80]
            mt = re.match(r"\s+(?:to|à)\s+(?:the\s+|la\s+|le\s+)", after,
                          re.IGNORECASE)
            if mt:
                sub = text[msched.end() + mt.end():]
                name = _candidate_from(sub, lang)
            else:
                name = ("Schedule " if lang == "en" else "annexe ") \
                    + msched.group(1).rstrip(".")
            yield [m.group("des"), items, name, article,
                   m.start(), m.end(), True]
            continue
        name, article = extract_name(text, pos, lang)
        yield [m.group("des"), items, name, article, m.start(), m.end(), False]

def _candidate_from(sub, lang):
    """Candidate instrument name at the start of a text fragment
    (used after 'Schedule III to the')."""
    fake = ("of the " if lang == "en" else "de la ") + sub
    name, _ = extract_name(fake, 0, lang)
    return name

def load_cache(cache_path):
    with open(cache_path) as f:
        return json.load(f)

def build_indexes(cache):
    """Per language: title index (normalized title -> [chapters]) and
    per (group, chapter): set of section labels."""
    titles = {"en": {}, "fr": {}}
    labels = {}
    for gname, recs in cache.items():
        lang = gname[:2]
        for rec in recs:
            labels[(gname, rec["chapter"])] = {s["label"] for s in rec["sections"]}
            for key in {norm_title(rec["title"]), strip_accents(norm_title(rec["title"]))}:
                if key:
                    titles[lang].setdefault(key, [])
                    if rec["chapter"] not in titles[lang][key]:
                        titles[lang][key].append(rec["chapter"])
    return titles, labels

_sorted_keys = {}

def resolve_name(name, lang, titles, _retry=False):
    """Longest-prefix match of the candidate name's tokens against
    the language's title index. If that fails and the candidate has
    at least 4 tokens, it may be a truncated prefix of one title
    ("Loi sur la faillite" for "Loi sur la faillite et
    l'insolvabilité"): resolve when exactly one chapter's title
    starts with it. Returns (matched name text, chapters) or
    (None, None)."""
    tokens = name.split()
    for k in range(len(tokens), 0, -1):
        cand = " ".join(tokens[:k])
        for key in (norm_title(cand), strip_accents(norm_title(cand))):
            hits = titles[lang].get(key)
            if hits:
                return cand, hits
    if len(tokens) >= 4:
        import bisect
        keys = _sorted_keys.setdefault(lang, sorted(titles[lang]))
        for keyform in (norm_title(name), strip_accents(norm_title(name))):
            pref = keyform + " "
            i = bisect.bisect_left(keys, pref)
            chapters = set()
            while i < len(keys) and keys[i].startswith(pref):
                chapters.update(titles[lang][keys[i]])
                i += 1
            if len(chapters) == 1:
                return name, sorted(chapters)
    # a footnote letter flattened into the title's last word
    # ("Civil Lunar Gateway Agreement Implementation Acta",
    # "Loi sur les mesures économiques spécialesc"): retry with
    # the final character of the candidate removed
    if not _retry and len(name) > 3 and name[-1].isalpha():
        return resolve_name(name[:-1], lang, titles, _retry=True)
    return None, None

def scan(src, cache):
    titles, labels = build_indexes(cache)
    chapter_of_file = {}
    for gname, recs in cache.items():
        for rec in recs:
            chapter_of_file[(gname, rec["file"])] = rec["chapter"]
    rows = []
    for gname, sub in LAYOUT.items():
        lang = gname[:2]
        d = os.path.join(src, sub)
        files = sorted(f for f in os.listdir(d) if f.endswith(".xml"))
        for fn in files:
            chapter = chapter_of_file.get((gname, fn), fn[:-4])
            root = ET.parse(os.path.join(d, fn)).getroot()
            sched = [0]

            def walk(e, ctx, site):
                if e.tag in WALK_SKIP_TAGS:
                    return
                if e.tag == "Schedule":
                    sched[0] += 1
                    ctx = f"sch{sched[0]}"
                if e.tag == "Section":
                    lab = ""
                    for c in e:
                        if c.tag == "Label":
                            lab = " ".join("".join(c.itertext()).split())
                            break
                    site = f"{ctx}:{lab}"
                if e.tag == "Text":
                    text = block_text(e)
                    if text:
                        for des, desigs, name, article, st, en_ in scan_block(text, lang):
                            ctx_snip = text[max(0, st - 110):en_ + 110]
                            rows.append({
                                "group": gname, "lang": lang,
                                "source_chapter": chapter, "source_file": fn,
                                "source_section": site,
                                "designator": des.lower(),
                                "designations": desigs,
                                "named_name": name or "",
                                "article": article,
                                "context": ctx_snip,
                                "pos": st,
                            })
                    return  # Text subtrees handled by block_text
                for c in e:
                    walk(c, ctx, site)

            walk(root, "body", "frontmatter")
        print(f"{gname}: scanned, {len(rows)} citations so far", file=sys.stderr)
    # resolution pass
    lang_labels = {}
    for (g, ch), s in labels.items():
        lang_labels.setdefault((g[:2], ch), set()).update(s)
    out = []
    for r in rows:
        lang = r["lang"]
        matched_name, hits = (None, None)
        if r["named_name"]:
            matched_name, hits = resolve_name(r["named_name"], lang, titles)
        if hits:
            kind = "named"
            r["named_name"] = matched_name
            tgt_ch, status0 = hits[0], "resolved"
        elif r["named_name"] and is_generic_name(r["named_name"], lang) \
                and is_proximal_self(r["named_name"], r["article"], lang):
            # "of this Act" / "de la présente loi": self-reference
            kind = "bare"
            r["named_name"] = ""
            tgt_ch, status0 = r["source_chapter"], "resolved"
        elif r["named_name"]:
            # a name phrase that is not a resolvable title: either a
            # proper name outside the index (provincial statute,
            # treaty, repealed Act) or a generic anaphoric name
            # ("of the Act" in a regulation is its enabling Act).
            # Unresolved, never a fault.
            kind = "named"
            tgt_ch, status0 = "", "unresolved"
        else:
            kind = "bare"
            tgt_ch, status0 = r["source_chapter"], "resolved"
        if kind == "bare" and r["source_section"] == "frontmatter":
            # front matter is not the instrument's operative text
            # (preambles, treaty texts, forms): a bare citation
            # there is not resolved to this instrument
            status0, tgt_ch = "unresolved", ""
        for desig, lead in r["designations"]:
            if status0 == "unresolved":
                status = "unresolved"
            else:
                if kind == "bare":
                    lab = labels.get((r["group"], tgt_ch), set())
                else:
                    # target may live in any group of this language
                    lab = lang_labels.get((lang, tgt_ch), set())
                status = "ok" if lead in lab else "fault"
            out.append({
                "group": r["group"], "lang": lang,
                "source_chapter": r["source_chapter"],
                "source_file": r["source_file"],
                "source_section": r["source_section"],
                "designator": r["designator"],
                "cited_designation": " ".join(desig.split()),
                "kind": kind,
                "named_name": r["named_name"],
                "target_chapter": tgt_ch if status0 == "resolved" else "",
                "target_section": lead,
                "status": status,
                "context": r["context"],
            })
    return out

REF_FIELDS = ["group", "lang", "source_chapter", "source_file",
              "source_section", "designator", "cited_designation",
              "kind", "named_name", "target_chapter", "target_section",
              "status"]

def write_csv(path, rows, fields, with_context=False):
    fs = fields + (["context"] if with_context else [])
    with open(path, "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=fs, extrasaction="ignore")
        w.writeheader()
        w.writerows(rows)

def draw_sample(rows):
    rng = random.Random(SAMPLE_SEED)
    strata = {}
    for i, r in enumerate(rows):
        strata.setdefault((r["lang"], r["kind"]), []).append(i)
    picked = []
    for key in sorted(strata):
        idxs = strata[key]
        rng.shuffle(idxs)
        picked += idxs[:SAMPLE_PER_STRATUM]
    sample = []
    for n, i in enumerate(sorted(picked), 1):
        r = dict(rows[i])
        r["sample_id"] = f"F1-S{n:03d}"
        r["stratum"] = f"{r['lang']}-{r['kind']}"
        r["verdict"] = ""
        r["judge_note"] = ""
        sample.append(r)
    return sample

def summarize(rows, sample):
    from collections import Counter
    c = Counter()
    for r in rows:
        c[("total",)] += 1
        c[("by_lang", r["lang"])] += 1
        c[("by_kind", r["kind"])] += 1
        c[("by_status", r["status"])] += 1
        c[("by_lang_kind", r["lang"], r["kind"])] += 1
        c[("by_lang_status", r["lang"], r["status"])] += 1
        c[("by_group", r["group"])] += 1
    judged = [s for s in sample if s.get("verdict") in ("TP", "FP")]
    tp = sum(1 for s in judged if s["verdict"] == "TP")
    summary = {
        "unit": "F1 plain-text references",
        "total_citations": c[("total",)],
        "by_lang": {k[1]: v for k, v in c.items() if k[0] == "by_lang"},
        "by_kind": {k[1]: v for k, v in c.items() if k[0] == "by_kind"},
        "by_status": {k[1]: v for k, v in c.items() if k[0] == "by_status"},
        "by_lang_kind": {f"{k[1]}-{k[2]}": v for k, v in c.items() if k[0] == "by_lang_kind"},
        "by_lang_status": {f"{k[1]}-{k[2]}": v for k, v in c.items() if k[0] == "by_lang_status"},
        "by_group": {k[1]: v for k, v in c.items() if k[0] == "by_group"},
        "faults": c[("by_status", "fault")],
        "precision_sample": {
            "seed": SAMPLE_SEED,
            "sample_size": len(sample),
            "judged": len(judged),
            "true_positives": tp,
            "false_positives": len(judged) - tp,
            "precision": (tp / len(judged)) if judged else None,
            "bar": 0.95,
            "outcome": None,
        },
    }
    if judged:
        summary["precision_sample"]["outcome"] = (
            "merged" if summary["precision_sample"]["precision"] >= 0.95
            else "draft")
    return summary

def judge(outdir):
    """Merge hand judgments (results/f1-precision-verdicts.json:
    sample_id -> {"verdict": "TP"/"FP", "note": ...}) into the
    sample CSV and the summary's precision block."""
    spath = os.path.join(outdir, "f1-precision-sample.csv")
    with open(spath, newline="") as f:
        sample = list(csv.DictReader(f))
        fields = list(sample[0].keys())
    with open(os.path.join(outdir, "f1-precision-verdicts.json")) as f:
        verdicts = json.load(f)
    for s in sample:
        v = verdicts.get(s["sample_id"])
        if v:
            s["verdict"] = v["verdict"]
            s["judge_note"] = v.get("note", "")
    with open(spath, "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=fields)
        w.writeheader()
        w.writerows(sample)
    summary = summarize([], sample)
    with open(os.path.join(outdir, "f1-summary.json")) as f:
        full = json.load(f)
    full["precision_sample"] = summary["precision_sample"]
    with open(os.path.join(outdir, "f1-summary.json"), "w") as f:
        json.dump(full, f, indent=1, ensure_ascii=False)
    print(json.dumps(full["precision_sample"], indent=1))

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("mode", choices=["scan", "judge"])
    ap.add_argument("--src", default="src-data/laws-lois-xml")
    ap.add_argument("--cache", default="src-data/cache.json")
    ap.add_argument("--outdir", default="results")
    a = ap.parse_args()
    if a.mode == "judge":
        judge(a.outdir)
        return
    cache = load_cache(a.cache)
    rows = scan(a.src, cache)
    write_csv(os.path.join(a.outdir, "f1-plaintext-refs.csv"), rows, REF_FIELDS)
    faults = [r for r in rows if r["status"] == "fault"]
    write_csv(os.path.join(a.outdir, "f1-plaintext-faults.csv"), faults, REF_FIELDS)
    sample = draw_sample(rows)
    sfields = ["sample_id", "stratum"] + REF_FIELDS + ["verdict", "judge_note"]
    write_csv(os.path.join(a.outdir, "f1-precision-sample.csv"), sample,
              sfields, with_context=True)
    summary = summarize(rows, sample)
    with open(os.path.join(a.outdir, "f1-summary.json"), "w") as f:
        json.dump(summary, f, indent=1, ensure_ascii=False)
    print(json.dumps(summary, indent=1, ensure_ascii=False))

if __name__ == "__main__":
    main()
