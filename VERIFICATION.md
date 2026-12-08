# Verification

How this repo was checked by agents who did not build it.
Steward separation of powers: generator, verifier, judge are
three different agents. Full reports are kept with the run
records; the findings are summarized here.

Date: Dec 8, 2026. Toolchain: Lean 4.23.0, Lake 5.0.0.

## Independent verifier: recount and re-check

The verifier wrote its own parser and its own check code. It
read the official XML and the parse cache directly. It did not
run the generator.

Counts, verifier recount against results/counts.json:

- Instruments: 11,748 (973 EN Acts, 4,901 EN regulations,
  973 FR Acts, 4,901 FR regulations). Match.
- Sections: 266,332. Subdivisions: 987,199. Match.
- Tagged references: 207,638 (internal 56,622, external
  137,694, definition 13,322). Match.
- Full-record sample checks against the raw XML matched for
  the Criminal Code in both languages, plus three more
  instruments.

Fault lists, verifier recomputation against results/ and the
theorems in Gen/:

- Internal faults: 2,652. External: 30,537 (no link 25,439,
  gazette 4,354, const 542, not in index 202). Definition
  faults: 10,441. Duplicate designations: 840. Divergences:
  3,329. All match.
- All 35,244 theorems in all 128 shards match the verifier's
  recomputed fault lists. 0 mismatches. Every theorem is
  proved by plain decide.

Build:

- results/build-log.txt: 128 unique PASS lines, one per shard.
  One FAIL line (Gen/en-acts-17.lean, parallel run, memory)
  with a later PASS for the same shard.
- The verifier re-checked 6 shards itself, sequential, all
  exit 0: en-acts-09 (Criminal Code), en-acts-17 (Income Tax
  Act), fr-acts-17, en-regs-01, en-regs-06, fr-regs-37.
- lake build CaLaw exits 0. No sorry, no native_decide, no
  axiom anywhere in the Lean files.

Constitution and branding:

- Constitution section counts and label sets exact
  (155, 4, 65), no duplicates, 5 labels spot-checked on the
  official page. The three no-duplicate theorems depend on
  no axioms at all.
- Branding files present; the banner SVG renders at 1280 by
  640 and the render is byte-identical to assets/banner.png.

Classification honesty:

- PASS. The README states the external fault breakdown where
  the headline number appears. No headline merges the fault
  classes into one error claim.

Verifier result: 10 items PASS, 1 item FAIL. The FAIL is git
cleanliness: at verification time the final build log lines
and the CHARTER follow-on section were uncommitted. The judge
ruled on that below.

## Judge: verdict

Per-unit ruling, on the verifier's evidence:

- Generator: PASS
- Constitution: PASS
- References: PASS
- Results: PASS
- Build: PASS
- Branding: PASS
- README: PASS

Overall verdict: DONE.

On the verifier's git FAIL: not a predicate failure. It is a
sequencing item. The close-out commit includes this verdict,
so it cannot precede the verdict. The commit that adds this
file is the step that closes it.

Gaps, classified:

- Fixed during the run: the parallel-check memory failure on
  the Income Tax Act shard (sequential PASS, verifier
  re-checked it), the generator and checker fix cycles listed
  in CHARTER.md, and the French-constitution item now stated
  in the README Limits as well as in Sources.
- Queued: French constitutional text; untagged plain-text
  references (follow-on F1); definition check at Act family
  scope (F2); remaining external fault classification (F3);
  fault tracing to amending laws (F4); bill linting (F5);
  the rules layer beyond the two-Act pilot (F6); meaning-level
  English and French comparison. Each is named in the README
  Limits.
- Accepted: the definition check's local-scope design, and
  the repo topics left unset (the token route gets a 403 on
  that endpoint; cosmetic).
