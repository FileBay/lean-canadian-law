# Verification run: ita-cwb, cross-family judge, google/gemini-4-neon

- **Block:** ita-cwb (Canada Workers Benefit, Income Tax Act ss. 122.7, 122.71, 122.72)
- **Layer:** 4, cross-family judge. The drafter and the stage 1 second reader were a different model family; this judge was blind to their reasoning.
- **Model:** google/gemini-4-neon (Google family), via the OpenRouter chat helper
- **Date:** 2026-12-09
- **Source version:** Income Tax Act as consolidated 2026-10-30 (lims point-in-time date 2026-06-18), from the src-data/laws-lois-xml snapshot 855cdfc (2026-11-16) held in the repo tree; packets quote that text
- **Scope:** 31 of 41 rules, 248 of 328 fields, judged field by field (kind, actor, statement, conditions, overrides, formula, amounts, defLinks) against the provision text in each rule's packet. The run stopped at packet 32 of 41 when the OpenRouter credit balance ran out; the 10 unjudged rules are listed under Not checked.

## Counts

- Raw judge verdicts on the final rules: 171 ok, 74 wrong, 3 missing, of 248 fields. Raw field error rate: 31.05 percent.
- By field (ok / wrong / missing): kind 18/13/0; actor 18/13/0; statement 14/17/0; conditions 15/16/0; overrides 22/9/0; formula 31/0/0; amounts 30/1/0; defLinks 23/5/3.
- Every disagreement was adjudicated against the full provision text in the official XML (the judge's packets often carry only a paragraph slice of the provision a rule encodes). Adjudicated result: **2 real defects**, both in defLinks. Adjudicated field error rate on the judged scope: 0.81 percent (2 of 248).
- Dispute classes: 62 packet-fragment flags (flagged content is in the full provision: a chapeau or sibling paragraphs the packet did not carry), 9 kind-taxonomy disputes, 3 field-classification disputes, 1 omission the stage 1 record already names as a gap.

## Real defects (2)

- **CWB-D-DEI-1186 / defLinks** (judge: missing): The statutory text explicitly references "the definition qualifying student in this subsection", which is omitted from defLinks.
  Adjudication: Real defect. Branches (b) and (c) of the s. 118.6(1) definition of designated educational institution turn on "the individual referred to in the definition qualifying student in this subsection"; the rule's statement carries that reference and defLinks is empty. The qualifying student definition is itself unencoded, so the missing link also names an unrecorded closure gap.
- **CWB-D-ESPOUSE / defLinks** (judge: missing): The text references "eligible individual" (twice), which is a defined term not linked in defLinks alongside "ineligible individual" and "cohabiting spouse or common-law partner".
  Adjudication: Real defect. The definition of eligible spouse in s. 122.7(1) is a definition of a term "of an eligible individual", and the rule's own actor and statement use "eligible individual" as a defined term, yet defLinks carries only CWB-D-IIND and CWB-D-COHAB. Sibling rules link CWB-D-EIND for the same usage. The link is missing.

No rule was changed by this run. The two defects are recorded here and in the registry for a separate fix decision.

## Disagreements with the earlier run, by class

The earlier run is the stage 1 second reading (Layer 3, same family as the drafter), whose final state was every judged field ok. This judge disagreed on 77 fields; the adjudication of each, against the full provision text, follows. Full per-field verdicts and reasons are in the companion JSON file.

### Packet-fragment flags (62): the flagged content is present in the full provision text; the packet carried only a slice of it

- CWB-122.7-1.3a / statement (judge: wrong)
- CWB-122.7-1.3a / conditions (judge: wrong)
- CWB-122.7-1.3a / overrides (judge: wrong)
- CWB-122.7-1.3b / statement (judge: wrong)
- CWB-122.7-1.3b / conditions (judge: wrong)
- CWB-122.7-1.3b / overrides (judge: wrong)
- CWB-122.7-10a / actor (judge: wrong)
- CWB-122.7-10a / statement (judge: wrong)
- CWB-122.7-10a / conditions (judge: wrong)
- CWB-122.7-10a / overrides (judge: wrong)
- CWB-122.7-10a / defLinks (judge: wrong)
- CWB-122.7-10b / actor (judge: wrong)
- CWB-122.7-10b / statement (judge: wrong)
- CWB-122.7-10b / conditions (judge: wrong)
- CWB-122.7-10b / overrides (judge: wrong)
- CWB-122.7-10b / defLinks (judge: wrong)
- CWB-122.7-11a / actor (judge: wrong)
- CWB-122.7-11a / statement (judge: wrong)
- CWB-122.7-11a / conditions (judge: wrong)
- CWB-122.7-11a / overrides (judge: wrong)
- CWB-122.7-11b / actor (judge: wrong)
- CWB-122.7-11b / statement (judge: wrong)
- CWB-122.7-11b / conditions (judge: wrong)
- CWB-122.7-11b / overrides (judge: wrong)
- CWB-122.7-12a / actor (judge: wrong)
- CWB-122.7-12a / statement (judge: wrong)
- CWB-122.7-12a / conditions (judge: wrong)
- CWB-122.7-12b / actor (judge: wrong)
- CWB-122.7-12b / statement (judge: wrong)
- CWB-122.7-12b / conditions (judge: wrong)
- CWB-122.7-5a / actor (judge: wrong)
- CWB-122.7-5a / statement (judge: wrong)
- CWB-122.7-5a / conditions (judge: wrong)
- CWB-122.7-5a / overrides (judge: wrong)
- CWB-122.7-5a / defLinks (judge: wrong)
- CWB-122.7-5b / actor (judge: wrong)
- CWB-122.7-5b / statement (judge: wrong)
- CWB-122.7-5b / conditions (judge: wrong)
- CWB-122.7-5b / overrides (judge: wrong)
- CWB-122.7-5b / defLinks (judge: wrong)
- CWB-D-ANI / kind (judge: wrong)
- CWB-D-ANI / actor (judge: wrong)
- CWB-D-ANI / statement (judge: wrong)
- CWB-D-ANI / conditions (judge: wrong)
- CWB-D-CHILD-252 / actor (judge: wrong)
- CWB-D-CHILD-252 / statement (judge: wrong)
- CWB-D-DEI-1186 / actor (judge: wrong)
- CWB-D-DEI-1186 / statement (judge: wrong)
- CWB-D-DEI-1186 / conditions (judge: wrong)
- CWB-D-EIND / kind (judge: wrong)
- CWB-D-EIND / actor (judge: wrong)
- CWB-D-EIND / statement (judge: wrong)
- CWB-D-EIND / conditions (judge: wrong)
- CWB-D-EIND / defLinks (judge: wrong)
- CWB-D-IIND / kind (judge: wrong)
- CWB-D-IIND / statement (judge: wrong)
- CWB-D-IIND / conditions (judge: wrong)
- CWB-D-IIND / overrides (judge: wrong)
- CWB-D-IIND / amounts (judge: wrong)
- CWB-D-WI / kind (judge: wrong)
- CWB-D-WI / statement (judge: wrong)
- CWB-D-WI / conditions (judge: wrong)

### Kind-taxonomy disputes (9): the judge proposes kinds the house type system does not have (deeming, entitlement, conditional selection, ministerial designation)

- CWB-122.7-10a / kind (judge: wrong)
- CWB-122.7-10b / kind (judge: wrong)
- CWB-122.7-11b / kind (judge: wrong)
- CWB-122.7-12a / kind (judge: wrong)
- CWB-122.7-2-family / kind (judge: wrong)
- CWB-122.7-2-single / kind (judge: wrong)
- CWB-122.7-3a / kind (judge: wrong)
- CWB-122.7-3b / kind (judge: wrong)
- CWB-122.7-3c / kind (judge: wrong)

### Field-classification disputes (3): true content the judge would place or read differently

- CWB-122.7-1.1 / actor (judge: wrong)
- CWB-122.7-2-single / statement (judge: wrong)
- CWB-122.7-2-single / conditions (judge: wrong)

### Recorded gap (1): an omission the stage 1 record already names as a gap

- CWB-122.7-1.2 / defLinks (judge: missing)

## Golden cross-check

Not completed. The golden packet (the statutory formulas for ss. 122.7(2), 122.7(3), 122.72(1) and 122.72(3), with the 9 expected amounts) was sent twice and the model returned an empty response both times. No substitute model was used. The 9 golden amounts stand on the stage 1 record: computed independently from the statute and reproduced exactly by evaluation in Lean.

## Not checked

- 10 of 41 rules not judged (CWB-122.7-12c, CWB-122.7-12d, CWB-122.71, CWB-122.72-1, CWB-122.72-2, CWB-122.72-3a, CWB-122.72-3b, CWB-122.72-5, CWB-122.72-6, CWB-122.72-7): the OpenRouter credit balance ran out mid-run (final affordability probe: 2,189 tokens)
- Golden cross-check not completed: the golden packet was sent twice (the completed driver run and one rerun) and the model returned an empty response both times; the 9 golden amounts were not independently recomputed by this judge
- French text: the packets carried the English provision text only
- Case law and CRA guidance: outside the packet by design

## Bottom line

On the 31 rules it could judge, the cross-family judge's raw disagreement rate was 31.0 percent, and almost all of it measures the packets, not the encoding: 62 of 77 flags name content that sits in the provision's chapeau or sibling paragraphs outside the paragraph slice the packet carried. Adjudicated against the full text, the final rules carry 2 real defects in 248 judged fields (0.81 percent), both missing definition links, both recorded for a fix decision. The judge therefore supports the stage 1 verdict on the judged scope (the post-fix rules are clean apart from the two links), with two limits stated plainly: 10 rules were never judged because the judge account's balance ran out mid-run, and the golden amounts were not independently recomputed by this judge. A rerun of the 10 remaining packets with full-provision packets, not paragraph slices, is the follow-up that would close both the scope gap and most of the packet noise.
