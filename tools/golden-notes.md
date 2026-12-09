# Golden corpus notes: how the expectations were read

Companion to `golden-expectations.json`. All numbers below were derived by reading the
raw Justice Canada LIMS XML in `src-data/laws-lois-xml/` with a standalone parser written
for this task. The project's `tools/generate.py` was not imported, run, or read, and none
of its outputs (`results/`, `Gen/`, `src-data/cache.json`) were used to build the
expectations. The comparison at the end of this file is the only part that touches the
published outputs, and it was written after the expectations were fixed.

## Reading rules used (identical for every file)

- A section's designation is the text of its direct `Label` child, whitespace-normalised.
- A `Section`, `XRefInternal`, `XRefExternal`, or `DefinitionRef` element is in-force
  unless it has a `RelatedOrNotInForce` ancestor. Everything inside a
  `RelatedOrNotInForce` element is block content, never in-force content.
- Context: `body` when the element has no `Schedule` ancestor; `schN` for the Nth
  `Schedule` element in document order (1-based). In every Act here the last two
  schedules are the related-provisions schedule (`id="RelatedProvs"`) and the
  amendments-not-in-force schedule (`id="NifProvs"`).
- Expansion of a combined label: a pair `A and B` / `A et B` counts as A and B. A range
  `A to B` / `A à B` expands to every designation in the sequence only when both ends
  parse as the same head plus an integer tail (for example `B.01.060 to B.01.066` is
  head `B.01.` plus tails 60 to 66, giving 7 designations, zero-padding preserved;
  `532.1 to 532.4` is head `532.` plus tails 1 to 4). Otherwise the range label is one
  literal designation (for example `422.3 to 424`, whose ends share no head).
- An internal reference's target is the text of the `XRefInternal` element itself.
  In this corpus `XRefInternal` never carries a `link` attribute; `XRefExternal`
  carries `link` and `reference-type` (and some carry no `link` at all; those are
  counted in `references_in_force_external_without_link` in the JSON).
- An internal fault is an in-force `XRefInternal` whose target text is not in the
  in-force expanded designation set. The set is global across body and schedules and
  ignores multiplicity, so a designation that exists only inside a schedule still
  resolves a body reference, and duplicate designations do not create faults.
- The JSON gives, per language file: section elements in-force, the expanded
  designation count with multiplicity, the distinct designation count, duplicate
  designations, the full combined/ranged label inventory with constituents, block
  item counts with per-item headings and section labels, reference counts and full
  reference detail, and the fault list.

## Headline numbers (elements in-force / designations expanded / distinct)

- E-5.6 en: 323 / 343 / 305. E-5.6 fr: 323 / 343 / 305.
- A-11.7 en: 15 / 147 / 147. A-11.7 fr: 15 / 147 / 147.
- C.R.C., c. 870 en: 1770 / 1910 / 1910. C.R.C., ch. 870 fr: 1770 / 1910 / 1910.
- B-1.01 en: 1379 / 1390 / 1390.
- A-1 en: 172 / 172 / 172. A-1 fr: 172 / 172 / 172.

Expanded minus distinct for E-5.6 (343 vs 305) is duplication, not expansion error:
Schedule II (sch2, Interim Provisions, 25 sections) and Schedule VI (sch7, 7 sections)
re-use low numbers that also exist in the body. The JSON lists every duplicated
designation with its multiplicity (for example `4` and `7` occur 4 times each).

## How each instrument was read

### E-5.6, Employment Insurance Act (en and fr)

- 418 `Section` elements in total in each language; 323 in-force (291 body, 25 in
  sch2, 7 in sch7), 95 inside related/not-in-force blocks.
- 9 schedules. sch1, sch3, sch4, sch5, sch6 contain tables or repealed text and no
  `Section` elements; sch2 (Schedule II, Interim Provisions) and sch7 (Schedule VI)
  contain the only in-force schedule sections. sch8 is `RelatedProvs`
  (RELATED PROVISIONS), sch9 is `NifProvs` (AMENDMENTS NOT IN FORCE).
- Blocks: en 90 `RelatedOrNotInForce` items holding 95 sections and 93 internal /
  102 external / 14 definition references; fr 89 items holding the same 95 sections
  and the same 93 / 102 / 14 block references. The en/fr item-count difference is a
  packaging difference in the source (one en item is split in two), not a content
  difference: section and reference totals inside the blocks are identical.
- In-force references: en 69 internal / 144 external / 10 definition; fr 72 / 141 / 10.
- Internal faults: 0 in both languages. Every in-force internal target, including
  targets that exist only because of the expanded ranges below, resolves.

### A-11.7, Anti-terrorism Act (en and fr)

- Small Act, no schedules, no blocks: 15 `Section` elements, all in the body, all
  in-force. Ten of the fifteen labels are combined (inventory below); the five single
  labels are `1`, `23.1`, `113`, `145`, `*146`.
- The combined labels are the sections that enact whole runs of Criminal Code
  sections. Hand check of the expansion: 22 + 7 + 12 + 2 + 2 + 29 + 11 + 26 + 5 + 26
  = 142 designations from the combined labels, plus 5 singles = 147.
- References: 0 internal, 4 external, 0 definition, in both languages. Faults: 0.
  One en external reference (the Canadian Charter of Rights and Freedoms, no `link`)
  sits outside any `Section`; in fr two external references carry no `link`.

### C.R.C., c. 870 / ch. 870, Food and Drug Regulations (en and fr)

- 1875 `Section` elements in total; 1770 in-force, all in the body; 105 inside
  blocks. 11 schedules, none of which holds an in-force `Section` (sch10 is
  `RelatedProvs`, sch11 is `NifProvs`).
- Blocks: 97 items, 105 sections, en 39 internal / 145 external / 20 definition
  references inside; fr 30 / 145 / 20.
- 50 combined labels in each language (inventory below): 17 pairs and 33 ranges.
- In-force references: en 20 internal / 169 external / 108 definition;
  fr 1 internal / 176 external / 110 definition.
- Internal faults: en 20, fr 1. Every one of them is explained by the source markup,
  in two groups (each fault in the JSON carries its classification):
  - Prefix-split designations (en only, 15 faults, all at B.25 sites): the source
    writes the designation as literal text `B.` followed by an `XRefInternal` whose
    text is only the tail, for example in B.25.010 the raw markup is
    `Subject to section B.<XRefInternal>25.013</XRefInternal>`. The element text
    `25.013` does not resolve; the intended designation `B.25.013` does exist
    in-force. The French file does not tag these passages as `XRefInternal` at all,
    which is why fr has none of these faults.
  - References to another instrument tagged as internal (en 5, fr 1): at B.01.001
    target `1` (en and fr), and at B.01.035 and B.01.467 target `229` (en only,
    twice each). In each case the same sentence names the Safe Food for Canadians
    Regulations through an `XRefExternal` with `link="SOR-2018-108"`, and the
    target is a section of that instrument, for example `paragraph
    <XRefInternal>229</XRefInternal>(1)(a) ... of the <XRefExternal
    link="SOR-2018-108">Safe Food for Canadians Regulations</XRefExternal>`.
  - Under the stated rule (element text against the in-force designation set) all
    20 en and 1 fr count as expected faults. A generator that silently repairs the
    prefix split or reclassifies the SOR/2018-108 references will disagree with
    these expectations; that disagreement is the audit signal, not an error here.

### B-1.01, Bank Act (en only)

- 1449 `Section` elements; 1379 in-force, all in the body; 70 inside blocks.
  7 schedules; sch6 is `RelatedProvs`, sch7 is `NifProvs`.
- Blocks: 49 items, 70 sections, 7 internal / 24 external / 2 definition references
  inside. All 7 `XRefInternal` elements in the whole file are inside blocks, so the
  in-force internal count is 0 and the in-force fault count is 0 by construction.
- In-force references: 0 internal / 303 external / 38 definition.
- Combined labels (4): `257 to 264` (range, 8), `422.3 to 424` (range, literal, 1),
  `502 and 503` (pair, 2), `532.1 to 532.4` (range, 4). 1379 elements plus 11 extra
  designations from expansion = 1390, all distinct.
- Note on the brief's example `106 to 185.1`: that label does not occur in this
  file. The string `185.1` occurs nowhere in `B-1.01.xml` (sections `106` and `185`
  exist as separate single labels). The decimal-range behaviour the example points
  at is exercised here by `532.1 to 532.4` (expands, shared head `532.`) and by
  `422.3 to 424` (does not expand, no shared head, counts as one literal label).

### A-1, Access to Information Act (en and fr)

- 196 `Section` elements; 172 in-force, all in the body; 24 inside blocks, exactly
  one section per block item. 4 schedules; sch3 is `RelatedProvs`, sch4 is
  `NifProvs`; sch1 and sch2 hold lists and no sections.
- Blocks: 24 items, 24 sections; en 17 internal / 36 external / 4 definition
  references inside; fr 18 / 35 / 4.
- No combined labels in either language, so elements = expanded = distinct = 172.
- In-force references: en 42 internal / 66 external / 13 definition;
  fr 30 / 63 / 13. Internal faults: 0 in both languages. This is the full
  independent recount the brief asked for: every in-force internal target in both
  files was checked against the 172-designation set and all resolve.

## Combined and ranged label inventory

Full constituents for every label are in the JSON (`combined_or_ranged_labels`).
Summary, English forms (French is identical with `et` / `à`):

- E-5.6 (both languages): `154 and 155` (pair), `168 to 186` (range, 19),
  `188 and 189` (pair). All in the body.
- A-11.7 (both languages): `2 to 23` (22), `24 to 30` (7), `31 to 42` (12),
  `43 and 44` (2), `45 and 46` (2), `47 to 75` (29), `76 to 86` (11),
  `87 to 112` (26), `114 to 118` (5), `119 to 144` (26).
- C.R.C. 870 (both languages, 50): pairs `A.01.020 and A.01.021`, `B.01.303 and
  B.01.304`, `B.02.011 and B.02.012`, `B.02.014 and B.02.015`, `B.09.020 and
  B.09.021`, `B.11.103 and B.11.104`, `B.13.023 and B.13.024`, `B.14.013 and
  B.14.014`, `B.21.022 and B.21.023`, `B.24.015 and B.24.016`, `C.01.055 and
  C.01.056`, `C.01.121 and C.01.122`, `C.04.011 and C.04.012`, `C.04.300 and
  C.04.301`, `C.06.100 and C.06.101`, `G.03.017.4 and G.03.017.5`, `G.04.004.4 and
  G.04.004.5` (17 pairs in total); ranges `B.01.060 to B.01.066` (7),
  `B.01.306 to B.01.310` (5),
  `B.06.009 to B.06.013` (5), `B.24.004 to B.24.014` (11), `C.01.410 to C.01.412`
  (3), `C.01.420 to C.01.422` (3), `C.01.430 to C.01.432` (3), `C.01.440 to
  C.01.442` (3), `C.01.450 to C.01.452` (3), `C.01.460 to C.01.462` (3), `C.01.470
  to C.01.472` (3), `C.01.490 to C.01.497` (8), `C.01.510 to C.01.513` (4),
  `C.01.520 to C.01.522` (3), `C.01.530 to C.01.532` (3), `C.01.540 to C.01.542`
  (3), `C.01.550 to C.01.552` (3), `C.01.560 to C.01.563` (4), `C.01.570 to
  C.01.572` (3), `C.01.590 to C.01.592` (3), `C.03.002 to C.03.005` (4), `C.03.007
  to C.03.011` (5), `C.03.030 to C.03.045` (16), `C.06.140 to C.06.142` (3),
  `C.06.150 to C.06.153` (4), `C.06.154 to C.06.156` (3), `C.06.157 to C.06.160`
  (4), `C.06.180 to C.06.183` (4), `C.06.230 to C.06.233` (4), `C.06.240 to
  C.06.242` (3), `C.06.260 to C.06.264` (5), `C.06.270 to C.06.280` (11),
  `D.05.001 to D.05.007` (7). Count check: combined labels contribute 190
  designations against 50 elements, so 1770 + 140 = 1910 expanded.
- B-1.01: `257 to 264` (8), `422.3 to 424` (literal, 1), `502 and 503` (2),
  `532.1 to 532.4` (4).
- A-1: none.

## E-5.6 sch8, section 226, reference to 224: verdict

**Verdict: NOT an in-force internal fault, in either language. It must not appear
in the E-5.6 in-force fault list (which is empty).**

Evidence, English file, Schedule 8 in document order (`sch8`, `id="RelatedProvs"`,
headed RELATED PROVISIONS):

- The citing section sits inside a `RelatedOrNotInForce` element whose `Heading`
  child reads, verbatim: `— 2009, c. 2, s. 226(2)`. That heading attributes the
  reprinted material to section 226 of the Budget Implementation Act, 2009, c. 2,
  a different statute from the Employment Insurance Act.
- The section (label `226`, subsection (2)) reads, in full: "The maximum number of
  weeks for which benefits may be paid in a benefit period that is established for
  a claimant who is included in Pilot Project No. 10 and whose benefit period has
  not ended before the second Sunday before the day on which this Act receives
  royal assent is to be determined in accordance with Schedule I to the Employment
  Insurance Act, as enacted by subsection 224(1)."
- The `XRefInternal` with text `224` is the `224` in "subsection 224(1)": a section
  of the 2009 source Act named in the block heading, not a (nonexistent) section
  224 of the Employment Insurance Act. Because the site is block content, the
  reference is counted in the block totals (E-5.6 blocks: 93 internal references),
  never in the in-force totals or faults.
- French file, same position: block heading `— 2009, ch. 2, par. 226(2)`, and the
  text ends "...édictée par le paragraphe 224(1)." Same verdict.
- Trap to note for the generator: sch8 contains a second section also labelled
  `226` (under heading `— 2016, c. 7, s. 226`), whose internal references point at
  207, 209, 210, 220, 231. Only the first 226, under the 2009, c. 2 heading,
  contains the reference to 224.

## Label forms the stated rules do not cover

- `*146` (A-11.7, en and fr, body): a section label with a leading asterisk. It is
  not a plain designation, pair, or range under the stated rules. The JSON counts
  it as one literal designation (so A-11.7 expanded = distinct = 147) and flags it
  in `uncovered_label_forms`. A generator that strips the asterisk, or drops the
  section, will disagree by one designation.
- Nothing else in the five instruments falls outside the rules. Two forms that
  look unusual but are covered, recorded here so they are not mistaken for
  uncovered forms: block-internal section labels are often subsection-style, for
  example `25(1)` in E-5.6's first related block (they are block content and never
  enter the designation set); and single designations with letter-bearing segments
  occur in C.R.C. 870, for example `B.14.032AA` and the `C.01A.001` series. Those
  are ordinary single designations under the rules.
- `422.3 to 424` (B-1.01) is covered by the rules as the literal-label case, and
  is recorded in the JSON with form `range-literal` and constituent count 1.

---
## Post-hoc comparison with the published outputs (written after the expectations)

This section, and only this section, uses the project's published `results/` files.
It was added after `golden-expectations.json` was complete.

### Agreements

- Internal faults: `results/faults-internal.csv` contains, for the five golden
  instruments, exactly 21 rows, and they are the same (site, target) pairs as the
  expectations: the 20 C.R.C., c. 870 en faults (B.01.001 to `1`; B.01.035 and
  B.01.467 to `229`, twice each; the 15 B.25 prefix-split faults) and the single
  C.R.C., ch. 870 fr fault (B.01.001 to `1`). It contains no internal-fault rows
  for E-5.6, A-11.7, B-1.01, or A-1 in either language, matching the expected
  fault count of 0 for those instruments.
- The E-5.6 sch8 verdict: `results/faults-internal.csv` has no E-5.6 row for the
  sch8 section 226 reference to 224, and `results/block-refs.csv` carries it as a
  block reference with site `sch8:226`, target `224`, and source heading
  `— 2009, c. 2, s. 226(2)` (fr: `— 2009, ch. 2, par. 226(2)`), exactly as the
  expectations state.
- Block reference counts: `results/block-refs.csv` row counts by kind match the
  expected block totals for all nine files, with no exceptions: E-5.6 en and fr
  93 internal / 102 external / 14 defref; C.R.C. 870 en 39 / 145 / 20, fr 30 / 145
  / 20; B-1.01 7 / 24 / 2; A-1 en 17 / 36 / 4, fr 18 / 35 / 4.
- Divergences: `results/divergences.csv` rows for these instruments are
  consistent with the en/fr asymmetries in the expectations, for example A-1
  internal targets only in English (`27`, `38`, `55`, `58`), E-5.6 target
  `152.17` only in French, and C.R.C. 870 targets `229` and `25.010` to `25.016`
  only in English (the prefix-split and SOR/2018-108 groups above).

### Disagreements and definitional differences

- No disagreement on any internal fault, block count, or the sch8:226 verdict.
- Duplicates are counted under a different definition, so the lists differ in
  shape without contradicting each other: `results/duplicates.csv` flags a
  designation only when it repeats within a single context (9 rows per E-5.6
  language: body `44`, `50`, `112`, `112.1`, `126`, `138`, and sch2 `4`, `7`,
  `14`), while the expectations count multiplicity across the whole instrument
  (28 duplicated designations per E-5.6 language, because Schedule II and
  Schedule VI re-use body numbers). Every published duplicate row is consistent
  with the raw labels the expectations were built from.
- `results/faults-defRefs.csv` and `results/faults-external.csv` apply predicates
  outside this task's scope (unresolved defined terms; external references with
  missing or unresolvable links, including the many `gazette` rows). The
  expectations record defref and external references as counts and full detail
  only, so no fault-level comparison is made for those two kinds.

## Amendment, Dec 8, 2026 (two Advocatus findings)

Two rules changed after this corpus was first written, both on
findings reported by Advocatus (Narrative Control) and verified
against the raw XML:

1. Quoted text set aside. ReadAsText and AmendedText content is
   the adapted or amended form of the host's own sections, not
   a second set of sections. E-5.6 carries 13 such sections in
   each language (the sections 153.1301 to 153.1309 adaptations
   of sections 44, 50, 112 and others). The first version of
   this corpus counted them in force, so E-5.6 read 323
   elements and 343 designations. Corrected: 310 elements, 330
   designations, distinct unchanged at 305 (the copies named no
   new designation). The quoted content is now an expectation
   of its own (quoted_set_aside), re-measured from the raw XML
   with an independent script.
2. Defined terms count wherever they appear. E-5.6 s. 58
   defines "insured participant" (French "participant") in the
   section's own text, its DefinedTerm element outside any
   Definition element. Recorded as a special case in the
   expectations file: the term must appear in the instrument's
   definition list and no definition fault may name it.

## Amendment 2, Dec 8, 2026 (model audit rules)

1. Cross-instrument references. A faulting internal reference
   whose provision names another instrument belongs to that
   instrument. For C.R.C., c. 870 this moves exactly the 5
   entries this corpus already classified as Safe Food for
   Canadians Regulations references: they are now expected as
   cross-references naming SOR/2018-108 with outcome
   "resolves". The 15 remaining host faults include the
   dropped-prefix B.25 forms, which name no other instrument
   in their operative text (their "SOR/2021-57" strings sit in
   historical notes, which are provenance, not naming).
2. Tombstones. E-5.6 carries 24 repealed placeholder sections
   per language (s. 15 is one), now an expectation of its own.
