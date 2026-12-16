# cc-appeals-indictable-rights run record

## Source and reviewer

- Target: Federal (Canada), Criminal Code (C-46), Part XXI, ss. 673–678.1.
- Source: Justice Canada `laws-lois-xml`, commit `855cdfc65207a6906c414e09a77d7f93267c5356`.
- English SHA-256: `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`.
- French SHA-256: `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`.
- LIMS point-in-time: 2026-07-18; current-date: 2026-07-21; cover-page consolidation date: 2026-07-22. Amendments in 2026, c. 12 and c. 19 reflected in the scoped provisions were in force by July 18, 2026. Later versions were not checked.
- Reviewer of record: drafting agent; OpenAI Codex, GPT-6 Luna; review date 2026-12-16; source version as stated above. No human sign-off or credentials recorded.

## Scope and encoding

- Eight live sections; 32 rules, including six definitions.
- Definition closure estimate: 23 terms: five encoded locally, Attorney General reused from `cc-foundations-general`, and 17 named gaps. The external references are CDSA s. 16, Cannabis Act s. 94, and Criminal Code provisions outside the slice.
- 24 prose conditions on 24 rules are marked as Design Plan v2 debt.
- Five override edges: three resolved inside the block and two marked unencoded. Fifty-one definition links. No typed formulas or amount computations. Three combination theorems and three non-formula golden cases.

## Independent second reading

The separate same-family reader examined all 32 rules against the full scoped English and French provisions and `docs/rule-shape.md`. No cross-family credit is claimed. Raw verdicts are in `second-reading-verdicts-2026-12-16.json`; post-fix checks are in `fix-check-2026-12-16.json`.

Raw verdicts were counted directly from the verdict file: 256 fields total—117 right, 117 not applicable, 18 missing, three contestable, and one wrong. Sixteen of 32 rules were right on every applicable field before fixes. The 22 field corrections were actor 2, statement 2, conditions 16, and overrides 2; two incomplete quote provenance findings were also recorded. All 24 original findings were resolved. Seven focused checks for accounting-driven refinements (one definition link, three `subjectTo` edges, the related definition statement, and the s. 678.1 kind and actor) were also resolved.

## Checks

- `python3 tools/rules_cc-appeals-indictable-rights.py`: `32 rules (6 definitions), 5 override edges (3 resolved inside the block, 2 marked unencoded), 51 defLinks, 3 combination theorems, 3 golden cases`; all quote, override-words and section checks pass.
- `lake env lean CaLaw/Rules/CcAppealsIndictableRights.lean`: exits clean.
- `lake build CaLaw`: `Build completed successfully (152 jobs).`
- `python3 tools/check_golden.py --committed-only`: passes.
- `python3 tools/check_counts.py`: passes.
- `python3 tools/check_design_rules.py`: zero errors; 77 warnings on pre-existing files and entries outside this slice.
- `python3 tools/comparators.py` with English and French C-46 XML: zero formula rules, zero unaccounted items.
- `python3 tools/accounting.py` with English C-46 XML: 32 rules, zero unaccounted items.
- `rg -n '\b(sorry|native_decide)\b' CaLaw Rules --glob '*.lean'`: no hits.

The golden cases cover (1) the law-only and fact/mixed-law conviction appeal thresholds, (2) the leave requirement and fixed-by-law exception for sentence appeals, and (3) the seven-day route to a court determination after a judge refuses leave. Amount fact patterns are not applicable because this slice computes no amounts.

No CBCA or provincial Securities Act intersection is encoded in this criminal procedure slice.
