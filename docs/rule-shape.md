# The rule shape: the encoding contract for the rules layer

One page that states what a contributed rule must look like. It is
derived from the F6 pilot as it stands: the core types in
CaLaw/Rules.lean, the encodings in tools/rules_pilot.py, rendered
to Rules/CriminalCode.lean and Rules/IncomeTaxAct.lean. Where the
pilot is silent, this document says so instead of inventing a
convention. New machinery (a field, a kind, a checker) starts as a
one-page proposal under CONTRIBUTING.md, never as a silent
extension inside a block.

## Where a rule lives

A rule is data, not a formula. The encoding is a record in a
Python data file under tools/, in the pattern of
tools/rules_pilot.py: the tool checks the data mechanically and
renders it to a slice file under Rules/, which the Lean kernel
then checks. Never edit a rendered Rules/*.lean file by hand; edit
the data and re-render. The slice file is the unit of publication:
one block, one slice.

## The record

Each rule is a `CaLaw.Rules.Rule` with exactly these fields:

- **id**: unique in the slice. Form: the Act prefix (`ITA` or
  `CC`), a hyphen, the provision designation flattened with
  hyphens, and a suffix letter when one provision yields several
  rules. Examples: `ITA-2-1`, `ITA-18-1A`, `CC-25-3`, `CC-2-MD`
  (a suffix may name the defined term).
- **provision**: the provision designation as cited, for example
  `"18(1)(a)"` or `"2"`. Must be the section label itself or the
  section label followed by a parenthesised subdivision; the
  kernel checks this (`provisionsMatchSections`).
- **sectionLabel**: the provision's section label in the
  structural layer, for example `"18"`. The kernel checks the
  section exists (`sectionsExist`).
- **kind**: one of the seven kinds below.
- **actor**: who bears the norm, in plain words ("a taxpayer
  computing income from a business or property", "the Minister").
  Definition rules carry `"the Act"`.
- **statement**: the rule in our words, one operative statement.
  It may, and where true must, record partial coverage in words
  (see Marked gaps).
- **conditions**: the conditions the provision attaches, as plain
  strings, including extent limits ("to the extent that...") and
  carve-outs written inside the provision's own text.
- **overrides**: the override edges, below. Empty list when the
  provision states none.
- **quote**: the source's words, verbatim from the official XML
  text layer, whitespace normalised. A quote must be a verbatim
  substring of the provision's section text; the checker tool
  verifies this mechanically, and verifies every override edge's
  `words` the same way. Take quotes from runs of operative text
  that do not cross a marginal note: marginal notes interleave in
  the text layer and are not part of the provision.

## The seven kinds

`RuleKind` in CaLaw/Rules.lean:

- **duty**: someone must do something (pay the tax, s. 2(1); keep
  records, s. 230(1)).
- **prohibition**: something must not be done or may not happen
  (no deduction for capital outlays, s. 18(1)(b); no conviction
  for a common-law offence, CC s. 9).
- **permission**: something may be deducted, done, or allowed
  (the deduction chapeaux of ss. 8(1) and 20(1)).
- **power**: someone is authorised to act on the world (inspect
  and enter, s. 231.1(1)).
- **definition**: the provision fixes what a term or a computed
  amount means. By the pilot's stated convention this kind also
  carries computation provisions (the definition of taxable
  income, s. 2(2); the rate schedule, s. 117(2)), purpose and
  principle statements, and scope provisions (CC s. 8(1)-(2)).
- **penalty**: liability to a penalty and its measure (s. 163).
- **exemption**: a class is taken out of a charge or a duty
  (s. 241(3), taking proceedings out of the confidentiality
  prohibitions).

### Two kinds that do not exist yet

The pilot's record names the strain plainly, and the fix is a
proposal, not an improvisation:

- **Application gate**: a provision that fixes when another rule
  applies (the GAAR gate, s. 245(4)). Until a proposal adds the
  kind, a gate is carried as a **definition** of the gated rule's
  reach, with the strain recorded in the statement (the pilot's
  ITA-245-4 is the worked example), and its edge to the gated
  rule is a `subjectTo` override edge sitting on the gate
  provision, where the gating words appear. Carrying a gate as an
  **exemption** is an error: it invents an exempt class. The
  pilot's first pass made it and the second reading caught it.
- **Saving**: a provision that preserves a right, a power, or a
  liability from the effect of another rule. Until a proposal
  adds the kind, a saving is recorded as an **exception**
  override edge on the preserving provision, whose target is the
  thing preserved (a power, a right), with a note saying it is a
  saving (the pilot's CC-9 contempt edge is the worked example).
  Carrying a saving as a condition is an error: the pilot's first
  pass made it and the second reading caught it.

## Override edges

An override is an edge, never a deletion: the overridden rule
keeps its own record, and the edge names the target and quotes
the override words. Each edge is an `OverrideEdge`:

- **kind**: one of five. `subjectTo` ("subject to X"),
  `notwithstanding` ("notwithstanding Y"), `forGreaterCertainty`,
  `exception` ("except...", "does not apply"), `deeming` (the
  provision directs that one thing be treated as another).
- **target**: the provision designation overridden (for example
  `"18(1)(a)"`), or, when the override aims outside the slice,
  the words that name the target (for example `"this Part"`,
  `"any other Act of Parliament or other law"`).
- **targetEncoded**: whether the target is the provision of
  another rule in the same slice. The checker computes this flag
  from the slice; do not hand-tune it. The kernel then proves
  every edge marked encoded resolves (`overridesResolve`).
- **words**: the override words, verbatim, substring-checked
  like the quote. The edge sits on the provision whose text
  contains the words, never on the provision they describe.
- **note**: anything the second reader needs about the edge; may
  be empty. One quoted phrase that carries several edges gets
  the full note on the first edge and empty notes on the rest.

Deeming edges are the special case: their target is a subject
matter, not a provision ("a trust, deemed an individual in
respect of the trust property"), so a deeming edge is never
marked encoded. Deeming rules themselves are ordinary rules
(usually kind **definition**) whose overrides carry the deeming
edges; a provision can deem more than once, and every deeming in
it needs its own edge. The pilot missed a whole second deeming
on its first pass (ITA-104-2); read for them.

## Definitions and definition links

- Every defined term a block relies on gets its own rule, kind
  **definition**, one rule per term (CC s. 2, ITA s. 248(1) are
  encoded term by term).
- A definition by cross-reference ("taxable capital gain has the
  meaning assigned by section 38") records the reference in its
  **statement**, not as an override edge: nothing is overridden
  (the pilot's ITA-248-TCG is the worked example).
- A block's definition closure (every term its provisions use,
  traced to a definition in the Act or the Regulations) is
  counted before drafting starts; definitions a block uses but
  does not encode are named in the block's pull request as gaps.

## Formulas and thresholds: the honest state

There is no typed formula field yet. The pilot carries
computation in words: a rate schedule inside the **statement**
(ITA-117-2), a measure inside the **conditions** ("the greater of
$100 and 50 percent of...", ITA-163-2). A typed expression field
(amounts, fractions, min and max, references to amounts computed
by other rules) is the largest piece of proposed machinery in
the scoping proposal; it does not exist, and a contribution must
not invent a private representation for it. Encode formulas in
words, exactly, and say in the statement that the computation is
carried in prose. A block whose point is its formulas (capital
gains, the benefit regimes) is still encodable this way; it is
how the pilot's slices stand.

Thresholds, day counts, deadlines, and dollar amounts likewise
live in **conditions** or the **statement** as text today.
Structured threshold fields are proposed machinery, same rule:
do not invent them.

## Marked gaps

Nothing is silently dropped. A gap is marked in one of three
ways, all visible in the published slice:

1. An override edge with `targetEncoded = false`: the target is
   outside the slice (another Act, a whole Part, a fact or a
   subject matter rather than a provision). 16 of the pilot's 29
   edges are marked this way.
2. A **statement** that names what is not encoded: "Only the
   chapeau is encoded; the listed amounts are not" (ITA-8-1,
   ITA-20-1); "the penalty amount is set by subsection (1.1),
   which is not encoded" (ITA-163-1).
3. A provision carried under a convention (computation,
   purpose, or gate carried as **definition**) with the strain
   recorded in the statement or the edge note.

Meaning that lives outside the statute book (a mental element
fixed by case law, an amount set by ministerial publication) is
a gap of the second kind: state what the text states, name what
it does not.

## What the kernel proves about a slice

Every slice file ends with these theorems, all proved by
`decide`, no `sorry`, no `native_decide` anywhere:

- `ids_unique`: rule ids are distinct.
- `sections_exist`: every rule's section exists in the Act's
  structural section list (the slice carries the list as
  `sectionLabels`).
- `provisions_match_sections`: every provision designation is
  its section label or the label plus a subdivision.
- `quotes_present`: every rule carries a non-empty quote.
- `overrides_resolve`: every edge marked encoded resolves to an
  encoded provision.
- Combination theorems (`combo_N`): `edgeExists` facts for the
  block's load-bearing interactions, the edges a reader would
  combine first. These are facts about the encoding, proved over
  it, not legal conclusions.

The checker tool additionally verifies, outside the kernel, that
every quote and every edge's words are verbatim substrings of
the provision's official XML text, and that every section label
is in the structural layer. Both layers must pass: the tool run
prints its counts and failures, and `lake env lean` on the slice
file must exit clean.
