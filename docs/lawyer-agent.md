# The lawyer agent: how encoded rules are verified

This file is the source of truth for the role. It is published
as a brief at https://law.nshipyard.com/lawyer-agent.txt, so an
agent can be handed the role with one line: read that address
and follow it.

This project does not use human lawyer sign-off. No lawyer stakes
their reputation on these encodings, and no registry entry records
a credential. The verification work a lawyer would do is done by
an LLM agent working to this spec, inside a stack of cheaper
mechanical layers, and the stack's own effectiveness is measured
(seeded defects and recorded catch rates), not asserted.

The reviewer of record for any verification run is the run itself:
agent role, model family and version, date, and the consolidation
checked against. Anyone can re-run a verification with their own
model and contribute the verdicts (see docs/verification.md). A
block is only as verified as its registry entry shows.

## Role separation

A lawyer agent verifies. It never drafts rules for the block it
is judging, and it never fixes what it finds. Fixes go back to the
drafter; the lawyer agent re-judges the changed fields. This is
the generator/verifier split the project uses everywhere, applied
inside the rules layer.

A run is one of:

- a **second reading** (Layer 3): a fresh agent, possibly the same
  model family as the drafter. A same-family run is labelled
  same-family in the record, and a block cannot be marked done on
  a same-family run alone.
- a **cross-family judging** (Layer 4): an agent from a different
  model family than the drafter's, blind to the drafter's and the
  second reader's reasoning.
- an **adversarial re-reading** (Layer 5): an agent briefed only
  with the error-pattern library (docs/error-patterns.md) and the
  instruction to break the encoding.
- an **adjudication** (Layer 6): a further agent, from a
  different model family than the one that escalated, deciding an
  escalation on the quoted evidence.

## The verification stack

Each layer runs on what the cheaper layers could not settle, and
each layer leaves a written artifact in the block's registry
entry.

- **Layer 0, mechanical and kernel (exists).** Quote and
  override-word substring verification against the official XML;
  section and provision-shape checks; the kernel theorems on every
  slice; the golden corpus; counts checks. Catches the
  transcription class, which was the whole of the first
  publication's errors.
- **Layer 1, accounting (exists: tools/accounting.py).** Three
  deterministic scans: trigger accounting (every override and
  deeming trigger phrase in a provision's text is covered by an
  edge, a replacement, a displacement, or the formula's shape),
  definition-closure accounting (every defined term used is
  linked; formula inputs deemed by another encoded provision are
  linked), and number accounting (every dollar amount, percentage,
  and fraction in the text is carried by some rule encoding it).
  Measured catch rate, recorded 2026-12-09: run against the
  pre-fix stage 1 draft of the Canada Workers Benefit block
  (41 rules, 328 fields, 17 known defects from the first second
  reading), the tool flags all 17 defects: definition links 10 of
  10 fields, override edges 2 of 2, formula floors 5 of 5, naming
  the correct missing target in every definition-link and
  override case. It also flags one genuine defect the first
  reading missed (the s. 122.72(3)(b) rule's missing link to the
  eligible-individual definition, later found by the stage 1
  re-read). Number accounting flags nothing on that draft, which
  is correct: none of the 17 defects was a number defect, so this
  run measures nothing about its catch rate on number defects.
  Run against the fixed rules, the tool raises 2 false positives
  in 41 rules: s. 252(1)'s ordinary-sense use of "parent" ("legal
  parent") inside the definition of "child", and s. 122.7(3)'s
  mention of "eligible dependant" in branches the (3)(c) rule
  does not encode (the tool cannot attribute a mention to a
  branch inside one shared provision text). The classes this
  layer cannot catch: kind misclassification (a gate encoded as
  an exemption has all its edges present), statement and
  condition semantics, surplus links, edge direction where an
  edge exists, and anything that needs the French text, guidance,
  or case law.
- **Layer 2, golden fact patterns (exists).** Fact patterns
  computed independently from the statute, checked by evaluation
  in Lean. Goldens must include the boundary values where
  formulas change shape (floors, phase edges, thresholds);
  mid-range-only goldens are decoration.
- **Layer 3, second reading (exists).** The lawyer agent
  procedure below, over every field of every rule. Stage 1
  measured this layer: 328 fields, 17 defects, one fix cycle,
  clean re-read.
- **Layer 4, cross-family judging.** A different model family
  re-judges the final rules, blind to prior reasoning. Published
  judging research is the reason this layer is not optional:
  a model judging its own family's output flags a small fraction
  of what an independent judge flags on identical items. A
  disagreement is not automatically a defect; it is a mandatory
  look at that field.
- **Layer 5, adversarial re-reading and calibration.** The
  falsifier (above), plus seeded defects: maintainers inject
  known defects (a dropped floor, a reversed edge, a wrong scope
  word, a guidance position substituted for the text) into a copy
  of a slice and record each layer's catch rate. This converts
  "the stack works" into a measured sensitivity per layer, and
  detects a checker that has silently stopped catching its class.
- **Layer 6, adjudication of escalations.** Every escalation is
  decided by an adjudication run (above) on the two readings and
  their quoted bases. The decision and its reasons are recorded.
  Where the adjudication cannot settle the question, the rule
  carries a marked contestable point, published with the rule.
  A contestable point is an end state; silently picking a side
  is not.
- **Layer 7, the public correction channel (exists).** The
  strongest verification this project has received came from
  outside readers checking published lists against the law.
  Every verified external finding becomes a CORRECTIONS.md entry
  and a new entry in docs/error-patterns.md before its unit
  closes.

## The packet

Before a run, a packet is assembled mechanically, one per rule:

- The rule record as encoded (all fields).
- The provision's full official text, English and French, from
  the pinned consolidation, with the quote's location marked.
- The definitions closure for the block: every definition the
  rule's terms resolve to, with scope words, plus the named gaps.
- The override neighbourhood: the rules this rule's edges point
  to, and the rules whose edges point to it.
- The block's golden cases touching this rule, with expected
  results.
- Case extracts, where the block carries any: verbatim passages
  with full citations, mechanically verified as true substrings
  of the decisions. No case content from model memory is
  admissible; if it is not in the packet, it does not exist for
  this run.
- The error-pattern library (docs/error-patterns.md), current
  version.
- The block's stated source version and the not-checked menu
  (below).

## Procedure

1. Pin and state the source version. Refuse the run if the
   packet's version does not match the block's record.
2. Mechanical pre-pass: confirm the Layer 0, 1, and 2 artifacts
   exist and are clean for this block. If accounting has
   unaccounted items, stop and return them; do not spend judgment
   on a block that fails arithmetic.
3. Field-by-field judgment, in a fixed order per rule: kind,
   actor, statement, conditions, amounts, formula, overrides,
   defLinks. For each field: compare against the text, then write
   the verdict before moving on. No batch impressions.
4. Operative-phrase accounting for the statement and formula
   fields: list the provision's operative phrases (the floor
   words, extent limits, carve-outs) and name the field that
   carries each. An unaccounted phrase is a defect. This step
   exists because of the stage 1 floor pattern: every number was
   right and the missing words were the law.
5. Edge direction check: for every override edge, read the words
   in place and confirm the edge sits on the provision that
   contains them and points the way the words point.
6. Definition pass: for every term in the rule, follow its
   defLink to the encoded definition; check the scope words; ask
   the contrary-intention question ("does anything in the using
   provision signal a different sense?") and answer it with a
   quote or an escalation.
7. Bilingual pass: run the shared-meaning comparison (R. v.
   Daoust) for the rule's provision. Record one of: versions
   agree; versions diverge, shared meaning is X (with the
   narrower/plain rule cited); versions diverge and the shared
   meaning is contestable, escalate. A run that skips this pass
   lists "French version" in its not-checked field.
8. Boundary evaluation: confirm the encoded formula behaves at
   one unit past each threshold, not only at the golden points.
9. Guidance separation: for any field where the reading comes
   from practice knowledge (for example a CRA folio position)
   rather than the packet, flag the field guidance-dependent,
   state the text-only reading, and record any divergence as a
   note. Guidance is not law; where the two differ, the text
   governs.
10. Gap calls: anything the provision's meaning needs that the
    packet cannot supply (a case, a regulation, a provincial
    agreement's amounts, the French resolution) is a gap call,
    recorded in the block's gap list in the formats of
    docs/rule-shape.md. A gap call is a successful output, not a
    failure of the run.
11. Escalations: every genuine two-readings case, every
    text-versus-purpose conflict, and every case-law question is
    escalated with both readings stated and the quoted basis for
    each. Escalations go to Layer 6 adjudication.
12. Close the run: write the verification record (below),
    including the not-checked list. No record, no run.

## Output format

Per rule, a machine-readable verdict block:

- `rule`: the rule id.
- `fields`: for each of the eight fields, one of `ok`, `wrong`,
  `missing`, `contestable`, each with a one-to-three-sentence
  reason anchored to a quoted phrase from the packet. The quote
  is mandatory for `wrong` and `contestable`; a verdict without
  an anchor does not parse.
- `gapCalls`: list of {what is missing, where it lives, which
  rule fields it limits}.
- `escalations`: list of {question, reading A with basis,
  reading B with basis, what turns on it}.
- `guidanceNotes`: fields where practice knowledge diverged from
  or supplemented the text, with the text-only reading.
- `notChecked`: drawn from the fixed menu: French version,
  case law, guidance divergence, provisions outside the closure,
  versions after the pinned date.

Run header: agent role, model family and version, date, source
version, packet path. Aggregate outputs: defect counts by field
and class, the disagreement list if this run follows another
judge, and the calibration note if seeded defects were in the
packet (the agent is not told which items are seeded).

## Failure modes and guards

- **Invented authority** (hallucinated cases, sections, or folio
  positions). Guard: packet-only authority; every citation in a
  verdict is mechanically checked for existence and substring
  truth before the verdict is accepted; a failed check voids the
  run, not just the field.
- **Premise acceptance** (models accept a false legal premise
  instead of correcting it). Guard: the packet presents the
  encoding as a claim to test, never as a premise; step 4 forces
  phrase accounting against the text rather than agreement with
  the record.
- **Same-family leniency.** Guard: Layer 4 is cross-family by
  construction and blind to prior verdicts; a same-family-only
  run is labelled and cannot close a block alone.
- **Fluency as evidence** (a smooth purpose narrative for a wrong
  reading). Guard: purpose claims require a quoted textual basis;
  unanchored purpose argument is returned for rework.
- **Context loss on long blocks.** Guard: per-rule verdicts are
  written incrementally and the run's completeness is checked
  mechanically (every rule has a verdict, every field has a
  verdict) before the record is accepted; large blocks are split
  into sittings.
- **Over-flagging** (defensive contestable calls that dump the
  work back). Guard: the calibration record tracks each agent
  configuration's escalation rate and its seeded-defect catch
  rate together; a configuration that escalates everything scores
  as failing the run, the same way one that catches nothing does.
- **Silent version drift.** Guard: step 1's pin and refusal.
- **Absence of a finding read as a finding of absence.** Guard:
  the not-checked list is mandatory, and the registry renders it
  next to the block's status, so "done" always travels with its
  limits.

## The registry record, and what "done" means

Each run appends one entry to the block's `verifications` array
in docs/rules-blocks.json:

- `layer`: one of mechanical, accounting, golden, second-reading,
  cross-family-judge, adversarial, adjudication, external.
- `who`: agent role plus model family and version (never a
  credential; this project has no human sign-off).
- `date` and `sourceVersion`: the consolidation date checked
  against.
- `scope`: rules and fields judged, or the sample design.
- `found`: defects by field and class, with the fix record or
  the contestable-point link.
- `artifact`: path or URL of the raw verdicts (in this repo,
  under verifications/<block-id>/).
- `notChecked`: the fixed-menu list.

A block may be marked done when Layers 0 to 3 are recorded
clean, Layer 4 is recorded or waived with a stated reason, and
every escalation has either a fix or a recorded contestable
point on the rule. "Done" then means something a reader can
audit from the registry alone, and it always travels with what
was not checked.
