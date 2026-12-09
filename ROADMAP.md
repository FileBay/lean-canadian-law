# Roadmap: the rules layer

The structural layer is complete: every federal Act and regulation
as Lean data, with kernel-checked reference proofs and published
fault lists (tag v0.2.0-data). This roadmap covers the next layer:
the rules themselves, encoded as typed logic that can be checked
and combined.

Status key: **done** (published in this repo), **in progress**
(being encoded now), **planned** (in the order below, not started).

## Where the rules stand

- Rules pilot: **done**. 63 hand-encoded rules (Criminal Code 32,
  Income Tax Act 31) in CaLaw/Rules, with a second reading and a
  published verdict: the encoding is trustworthy, and hand encoding
  is too slow to scale. The scale route is a machine-drafted first
  pass with a full independent second reading.
- Stage 1, the measurement: **done**. The Canada Workers Benefit
  regime (below) was encoded end to end by the machine-draft route.
  The drafter's field-level error rate measured 5.2 percent
  (17 of 328 fields), and the kill rule fixed in advance (stop if
  the second reading costs more than about half the hand rate per
  provision) was not triggered: the second reading was a checking
  job, not a re-encoding job. The full-Act decision now has its
  measured input and remains Richardson's.

## The order

Coverage follows what people feel first, not the printed order of
the Act. Machinery and anti-avoidance come last, because they only
mean something once the rules they guard exist.

### Individuals

1. **done**: Canada Workers Benefit (ss. 122.7, 122.71 and
   122.72), the stage 1 measurement regime. Refundable,
   formula-driven, with a disability supplement and advance
   payments. 41 rules, closed over the definitions the regime
   uses; error rate, golden cases and combination findings in
   results/stage1-cwb-summary.json.
2. **planned, with a head start**: Canada Child Benefit
   (ss. 122.6 to 122.64). A contributor has hand-encoded s. 122.61
   downstream; the regime joins this roadmap through that work
   (see PR #1) or a later batch.
3. **planned**: Income basics and common deductions. Employment
   income, other income, RRSP deduction, child care expenses,
   moving expenses.
4. **planned**: Non-refundable credits. Basic personal amount,
   spouse or common-law partner amount, age amount, medical
   expenses, charitable donations, tuition, disability.
5. **planned**: Capital gains, including the principal residence
   rules.
6. **planned**: Registered plans. RRSP and RRIF, TFSA, FHSA, RESP:
   contribution room, withdrawals, over-contribution penalties.
7. **planned**: Seniors and families. Pension income splitting,
   the pension income amount, caregiver amounts.

### Businesses and corporations

1. **planned**: Corporate basics and rates, including the small
   business deduction.
2. **planned**: Capital cost allowance.
3. **planned**: SR&ED credits.
4. **planned**: Losses and carryovers, including loss restrictions
   on a change of control.
5. **planned**: Dividends and integration, including refundable
   taxes and the capital dividend account.
6. **planned**: Partnerships and trusts.

### Machinery

1. **planned**: Anti-avoidance, including the general
   anti-avoidance rule. Its judgment calls live partly in case law;
   the encoding records the structure and marks those calls as
   gaps, never as satisfied rules.
2. **planned**: Administration: filing, assessment, penalties,
   interest, objections.
3. **planned**: International: Part XIII withholding and the
   foreign affiliate rules. Program-sized; may split off as its
   own decision.

### Then the Criminal Code

**planned**, after the Income Tax Act. Offences, penalties,
defences, and procedure; almost no formulas; mental elements that
live partly in case law and get marked as gaps the same way.

## How a block gets built

Same pipeline for every block: the definition closure is counted
first (every term a provision uses must trace to a definition in
the Act or the Regulations), then machine-drafted rules, a full
independent second reading, a fix cycle, and a kernel-checked slice
published per block under the verification standard in CHARTER.md.

The second reading is one layer of a stack, specified in
docs/lawyer-agent.md: mechanical and kernel checks, the Layer 1
accounting scans (tools/accounting.py), golden fact patterns, the
second reading itself, cross-family judging by a model from a
different family than the drafter's, adversarial re-reading
against the error-pattern library (docs/error-patterns.md), and
adjudication of whatever the layers escalate. Each layer's run is
recorded in the block's registry entry, with what it found and
what it did not check; a block is done when the layers are
recorded as that document defines. Anyone can add a judging run
to a done block (docs/verification.md).

## Taking a block as a contributor

Read CONTRIBUTING.md first. Contributions change the generator or
the hand-written core, never the generated files.

Blocks are claimed, so two people never encode the same ground
twice. The registry in docs/rules-blocks.json lists every block
above with a stable ID and a status (unclaimed, claimed, in
review, done). To take a block, open an issue titled
`Claim: <block-id>` from the block-claim template, after checking
the registry and open claim issues; the claim is the first
outward action, before any encoding. A claim lapses 30 days
after its last update if no pull request has appeared. The
landing pull request sets the block's registry entry to done and
closes the claim issue.

The whole flow can be handed to your own AI agent:
docs/contributor-prompt.md holds one copyable prompt that walks
an agent through setup, the claim, the encoding by the house
method (draft, separate second reading, golden cases,
kernel-checked slice), and the pull request with its evidence.
The encoding contract it follows is docs/rule-shape.md. New rule
machinery (a rule kind the type system does not have yet) starts
as a one-page proposal, per CONTRIBUTING.md.
