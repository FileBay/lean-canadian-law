# Fix cycle: ita-capital-gains, after the second reading

The second reading (tools/_cg_drafts/verdict_01.json, one reader run,
45 rules, 24 right on every field) filed 32 corrections. Each was
checked against the statute text in tools/_cg_drafts/text/ and the
contract in docs/rule-shape.md before it was applied. Only the data
file tools/rules_ita-capital-gains.py was edited; the slice, the
rules JSON and the boundary suite were re-rendered from it. The ids
changed are in changed_ids.json (key "1" is verdict_01).

Result: 32 applied, 0 rejected. Rule count 45 -> 46 (ITA-248-CL
added from the "missing" list). Override edges 28 -> 31 (13 resolved
inside the block, 18 marked unencoded). Definition links 97 -> 111.
Typed formulas unchanged (18); no formula changed.

## Corrections, by field

### overrides (3): applied

| Rule | Edge added | Why it holds |
|---|---|---|
| ITA-248-DISP | exception, target "any provision of this Act that expressly provides otherwise", words "except as expressly otherwise provided" | The words yield the definition to other provisions of the Act, so they point outside the provision's own text; under the registered-plans rule (an edge where the words point at another provision, a condition where the carve-out targets nothing else) this takes an edge. The block already carries the same kind of clause, "Except as otherwise expressly provided in this Part", as an exception edge on ITA-40-1A. The condition is kept. |
| ITA-257 | exception, target "any provision of this Act that specifically provides otherwise", words "Except as specifically otherwise provided" | Same reasoning. Precedent: ita-ccb's ITA-257 carries this same exception edge (target "any specific provision of this Act providing otherwise"). The condition is kept. |
| ITA-54-ACB | exception, target "any provision of this Act that otherwise provides", words "except as otherwise provided" | Same reasoning. Precedent: ita-corp-basics ITA-125-2 carries "except as otherwise provided in this section" as exception edges. The condition is kept. |

Not filed as a correction and not applied: the reader's side remark
that ITA-40-1B could carry a second, note-less edge for the shared
s. 40(1) chapeau. The reader called the present form "acceptable",
and the edge already sits on ITA-40-1A.

### actor (10): applied

ITA-39-1.1B, ITA-39-1.1C, ITA-40-1A, ITA-40-1B, ITA-40-1.1,
ITA-40-2B, ITA-40-2C, ITA-40-2G, ITA-46-1A, ITA-46-1B: "a taxpayer"
or "an individual" -> "the Act".

Evidence that this is the convention: docs/rule-shape.md, The record,
actor: "Definition rules carry `\"the Act\"`." The section on kinds
says the definition kind "also carries computation provisions (the
definition of taxable income, s. 2(2); the rate schedule, s. 117(2))".
The pilot those words come from carries "the Act" on every one of its
13 ITA definition rules, computations included (ITA-2-2, ITA-38-A,
ITA-117-2). ita-ccb, ita-corp-basics and ita-gst-credit carry "the
Act" on every definition rule. Some blocks depart from it
(ita-income-basics, ita-sred, ita-registered-plans), but the contract
is explicit and this block was itself split (33 "the Act", 10 not).
Who the computation applies to (an individual other than a trust, a
taxpayer) stays in each rule's statement and conditions. The
permission ITA-40-1A3 and the prohibition ITA-40-2A keep "a taxpayer".

### statement (3): applied

- ITA-40-1.1, para. (c)(i). The text: "any land in Canada or
  depreciable property in Canada of a prescribed class that was used
  by the taxpayer, the spouse or common-law partner of the taxpayer, a
  child or a parent of the taxpayer in a farming or fishing business
  carried on in Canada,". The draft tied the persons to "carried on"
  rather than to "used". Rewritten to match the text. The reader asked
  for "the same change to the matching condition". No condition
  carries this phrase (the condition reads "the property is one of the
  farm, fishing or qualified small business corporation properties
  listed in para. (c)"), so no condition changed.
- ITA-40-2G, subpara. (iv)(A). The text: "under which the taxpayer is
  a beneficiary or immediately after the disposition becomes a
  beneficiary,". "is or becomes" became "is a beneficiary or becomes a
  beneficiary immediately after the disposition".
- ITA-54-PR, para. (c)(ii). The text: "(B) by a person who was
  throughout the year the taxpayer's spouse or common-law partner
  (other than a spouse or common-law partner who was throughout the
  year living apart from, and was separated under a judicial
  separation or written separation agreement from, the taxpayer), (C)
  by a person who was the taxpayer's child (other than a child who was
  at any time in the year a married person, a person who is in a
  common-law partnership or 18 years of age or older)", and (D) has
  the same test for the taxpayer and the sibling. "Unmarried minor"
  became the statutory test in all three places, and the spouse test
  now follows the text.

### conditions (2): applied

- ITA-39-1C. The text of subpara. (vi): "except that this
  subparagraph shall not apply in respect of a share or substituted
  share that was acquired after 1971 from a person with whom the
  taxpayer was dealing at arm's length,". The condition is added, and
  the statement's list of reductions now mentions it, as the fix asked.
  This is an internal carve-out, so it goes in conditions (no edge).
- ITA-40-2G. The condition "subpara. (iv)(A): the taxpayer is a
  beneficiary, or becomes one immediately after the disposition" is
  added, the twin of the (iv)(B) condition.

### amounts (3): applied

- ITA-54-PR: ("age_threshold_years", 18, 1). "18 years of age or
  older" appears in (c)(ii)(C), (c)(ii)(D) and (c.1).
- ITA-54-SL: ("exception_window_days", 30, 1). Paras. (f) and (g):
  "within 30 days after the disposition".
- ITA-40-2B: ("D_fmv_multiplier", 11, 10). Subpara. (i) of D: "E –
  1.1F where". The computation of D stays in prose.

### defLinks (11): applied

Each link names a term the provision's text uses, and each target is
a definition rule in this block:

| Rule | Added | Statute words |
|---|---|---|
| ITA-54-ACB | ITA-248-PROP | "of any property at any time" |
| ITA-54-SL | ITA-40-1B | "the taxpayer's loss from the disposition of a particular property" |
| ITA-39-1.1B | ITA-248-DISP | "from dispositions of currency" |
| ITA-39-1.1C | ITA-248-DISP | "from the disposition of currency" |
| ITA-40-1A3 | ITA-248-PROP, ITA-248-DISP | "proceeds of disposition of the property" |
| ITA-40-1.1 | ITA-40-1A | "in computing the taxpayer's gain from the disposition of a property" |
| ITA-40-2A | ITA-40-1A, ITA-248-PROP | "in computing a gain for a taxation year"; "the purchaser of the property sold" |
| ITA-40-2C | ITA-248-PROP | "property that was at any time the taxpayer's principal residence" |
| ITA-41-1 | ITA-248-DISP | "from dispositions of listed personal property" |
| ITA-41-2 | ITA-248-DISP | same words |
| ITA-41-3 | ITA-248-DISP | same words |

## The verdict's other items

- Missing, 248(1) "capital loss": encoded as ITA-248-CL, the same
  shape as ITA-248-CG (a definition by cross-reference, defLink to
  ITA-39-1B, statement "nothing is overridden"). The quote is
  verbatim: "capital loss for a taxation year from the disposition of
  any property has the meaning assigned by section 39;".
- Missing, unnamed defined terms. These are named in closure.md, in
  the section "After the second reading". Small business corporation,
  qualified donee, majority-interest partner, personal trust,
  specified beneficiary and qualifying individual were already gap
  rows there. Excluded property within s. 95(1) was not, and is now
  added. The closure count is 59 -> 61.
- Missing provisions: s. 40(1.2) to (1.4), s. 46(2) to (4), the other
  paragraphs of s. 40(2), and s. 40(3) to (16). They are not encoded
  in this cycle. They were already listed in the registry entry's
  remaining scope, and closure.md now lists them too.
- Convention 2 (prFraction): accepted. Its limits are recorded as L1
  in CaLaw/Rules/CapitalGainsProperties.lean (nothing checks that B and
  C are whole counts, that C > 0, or the one-plus rule, and the
  boundary suite discriminates prFraction only). The reader suggested
  a property for the one-plus case: it is stated and proved over the
  full range as pr_gain_nil_of_fraction_ge_one.
- s. 40(2)(c)(ii) negativity: recorded as limit L2 in the property
  file, with farm_land_election_can_be_negative as the witness ($500
  gain, one year, -$1,500). farm_land_election_le_land_gain is proved.
  The formula is not changed, because the reader accepted the bare
  subtraction as the text. The registry's properties field moves from
  proved to limits-recorded, since docs/rule-shape.md says the field
  takes the weaker value when both apply.
- Convention 1 (s. 257 floor): accepted. The registry's
  comparatorsNote now says the floor on the six C3 flags comes from
  s. 257, not from the provisions' own words. It also records the
  s. 38(a.3)(ii) French divergence the reader flagged. The scan raised
  no flag there, and the value is the same.
- Convention 3 (ITA-38-AF): accepted. No change.
- Bilingual: 45 entries. Three read "diverge" (ITA-257, ITA-38-A3,
  ITA-40-1A3), all on wording or labels only, with the substance the
  same. None needs a change.
