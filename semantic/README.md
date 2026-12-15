# Add a semantic verification

A verdict covers one stated relationship between a Lean evaluator and a
reading of pinned text. Review of the reading remains a separate task.
See the [snapshot](coverage.md) and [per-binding limits](coverage.json).
Each successful semantic CI run publishes current tables in its summary
and JSON in the semantic-checks-output artifact.

1. Pick a block in [the registry](../docs/rules-blocks.json) and an exact
   rule ID from its generated module. In [targets.json](targets.json)
   record these under a stable semantic ID. Use a null rule for auxiliary
   findings. List any competing interpretations even when both are proved.
2. Pin both languages in [interpretations](interpretations) at
   [the source commit](../docs/source-commit.txt). Use the source provider's
   section or subsection text and span functions. Record the reading, inputs,
   assumptions and unresolved dependencies. For a shared provision, reuse
   the same bilingual spans. The source check replays the text and SHA-256
   against Justice Canada. Extend the provider for new source formats.
3. Write a reference from the text and prove correspondence with the actual
   evaluator in [CaLaw/Semantics](../CaLaw/Semantics). Import new modules
   through Adapters. For a composed calculation expose intermediate values
   if a later stage can hide errors. See pensionStages in Benefits.lean.
4. Add a [binding](bindings.json) using the exact pins, interpretation ID,
   declaration, scope and theorem. Use the family benefit as a Route B
   example and changedFindings as a Route C example. Add the semantic ID to
   REQUIRED in [the verdict policy](../tools/semantic_ci_verdict.py).
5. In a clean checkout with the pinned Lean toolchain, run the commands
   below. Review the generated changes and commit both coverage files.
   Local envelopes can cause skipped checks. Use a fresh checkout for a
   published run.

```sh
python3 -m pip install lxml 'semantica @ git+https://github.com/richardsondx/semantica@8b25b04ff58705045480408d93278ff66557d966'
python3 tools/semantics/check_sources.py .lake/semantic-xml --fetch
python3 -m unittest discover -s tests -p 'test_semantic_*.py'
lake build CaLaw CaLawSemantics
semantica check --changed --project . --json > semantica-check.json
python3 tools/semantic_ci_verdict.py
python3 tools/semantic_coverage.py semantica-check.json
```

## Counting rules

Each generated rule record is identified by block and ID. The report matches
the ID sets in results against both Rules and CaLaw/Rules, including the two
F6 pilot files. A second theorem on the same record adds no coverage.
The two section 222(6) checks count once, and the ordinary causation findings
model contributes no separate encoded rule. Section 222(4) is not credited
for checking a list of possible classifications.

The instrument denominator uses one language in results/counts.json to
avoid counting translations twice. Act groupings come from the registry.
The PCMLTFR blocks cover the parent Act's definitions and SOR/2002-184.
Extend the regulation mapping in the generator when adding another regulation.
No inventory of all possible legal rules is assumed.
