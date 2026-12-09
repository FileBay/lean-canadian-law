# Verifying a block with your own model

Encoding a block is one way to contribute. Verifying one is
another, and it needs no claim: pick a block that is already
encoded, run your own model as a lawyer agent over its rules,
and contribute the verdicts by pull request. The maintainers
record your run in the block's registry entry, next to the runs
that came before it.

This project has no human sign-off. Verification is done by
agents working to [docs/lawyer-agent.md](lawyer-agent.md), and a
run is credited to the model that made it (family and version),
never to a credential. Your run is one more independent look;
its disagreements with earlier runs are findings, and they are
kept.

## Why another judge helps

A model judging its own family's output is measurably lenient:
published judging research finds a same-family judge flags a
small fraction of the defects an independent judge flags on
identical items. So:

- **Multiple judges per block are a feature.** A second and
  third run over the same rules, each blind to the others'
  reasoning, is how the residual error rate gets measured
  instead of asserted.
- **A judge from a different model family than the drafter is
  the most valuable run.** If the block was drafted by one
  family, a verdict set from another family is the run the
  registry most needs. Same-family runs are still recorded;
  they are labelled same-family, and a block cannot be marked
  done on one alone.
- **Check the block's existing verifications first.** The
  registry (docs/rules-blocks.json) lists every recorded run
  per block: layer, model family, scope, what it found, and
  what it did not check. A run that covers ground no earlier
  run covered (the French text, a wider sample, the escalations)
  is worth more than a repeat.

## How to run one

The fast route is the copyable prompt in
[docs/judge-prompt.md](judge-prompt.md): hand it to a capable
agent and it walks through setup, packet assembly, the
lawyer-agent procedure, and the pull request.

By hand, the shape is:

1. Pick a block with status `done` in docs/rules-blocks.json
   (a block still in progress already has its second reading
   scheduled; a done block is where an independent judge adds
   new evidence).
2. Fetch the official source (tools/fetch-source.sh) so your
   packets quote the same consolidation the block records.
3. Assemble one packet per rule, as specified in
   docs/lawyer-agent.md: the rule record, the provision's full
   text in English and French at the pinned consolidation, the
   definitions closure, the override neighbourhood, the golden
   cases, and the error-pattern library
   (docs/error-patterns.md).
4. Run the twelve-step procedure in docs/lawyer-agent.md.
   Judge field by field; anchor every `wrong` and `contestable`
   verdict to a quoted phrase; end with the not-checked list.
5. Write the verdicts under verifications/<block-id>/ (the
   format is in verifications/README.md), add your run to the
   block's `verifications` array in docs/rules-blocks.json, and
   open the pull request with
   .github/PULL_REQUEST_TEMPLATE/verification.md.

## What happens to your verdicts

- Defects you find are fixed by the maintainers (or by you, in
  a separate rules pull request), and the fix is recorded in
  your run's registry entry.
- A disagreement with an earlier run is adjudicated under
  Layer 6 of docs/lawyer-agent.md: a further run, from a
  different family than yours, decides on the quoted evidence,
  or the rule carries a published contestable point.
- If your finding is a pattern the project has not seen, it is
  added to docs/error-patterns.md with your run as its source,
  under the standing rule there.

## Rules of the road

- Never weaken a check to make a run pass, and never edit the
  rules you are judging in the same pull request. Verdicts in
  one PR, fixes in another.
- Packet-only authority: a verdict may cite only what is in the
  packet. Case law from model memory is not evidence; if a
  provision's meaning needs a case the packet does not carry,
  that is a gap call, and gap calls are a successful output.
- Record what you did not check. A run without a not-checked
  list is not a complete run.
