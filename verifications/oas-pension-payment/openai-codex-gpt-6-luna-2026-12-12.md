# Verification run: `oas-pension-payment`

- **Block:** `oas-pension-payment` — Old Age Security Act (O-9), Part I, ss. 8–9.3.
- **Layer:** `cross-family-judge` (Layer 4).
- **Reviewer of record:** independent lawyer agent, OpenAI Codex (`gpt-6-luna`).
- **Same family as drafter?** No. The block notes identify the drafter's family as Anthropic Claude; the main registry records the same-family second reading as Anthropic Claude (`claude-opus-5-5`).
- **Date:** 2026-12-12.
- **Source version:** Justice Canada O-9 XML, `lims:pit-date=2025-10-01`, `lims:lastAmendedDate=2025-10-01`, `lims:current-date=2025-10-14`, English and French.
- **Statement hash:** `stmt-cbe338fd`, verified in `upstream/main:docs/rules-blocks.json` and claim issue #935.

## Scope

Judged all 31 rules and all 248 fields in the required order: kind, actor, statement, conditions, amounts, formula, overrides, and defLinks. The packet included each rule, full official EN/FR provision text, the s. 2 definitions closure, override neighbourhoods, golden cases, and the error-pattern library. No block-specific golden cases are present. An isolated fresh second reading was also completed using only the draft rules, official O-9 EN/FR XML, and `docs/rule-shape.md`.

## Findings

- **19 contestable fields:** 14 actor fields (`OASPAY-8-1A`, `8-1B`, `8-2`, `8-2.1`, `8-3`, `9-1A`, `9-1B`, `9-3A`, `9-3B`, `9-5A`, `9-5B`, `9.1-2`, `9.1-4`, `9.2-RESUME`); `OASPAY-8-2.statement`; and `OASPAY-9-2` and `OASPAY-9-4` statement and overrides. The raw verdict file anchors each call to the statutory wording.
- **s. 8(2) scope:** the statement's “where an applicant turned 65” may broaden the opening class, which is “a person who has applied to receive a pension.” The linked definition also includes deemed and waived applications; whether the later “applicant” reference carries that broader scope here remains contestable.
- **Bilingual effect in ss. 9(2) and 9(4):** English says payment “may be continued without suspension”; French says there is no suspension, under “Malgré le paragraphe (1)/(3).” The encoded statements and edges preserve the English permission but do not resolve the stronger mandatory French effect. Both provisions remain contestable on the packet.
- **s. 9(1) timing:** the independent reading supports the same trigger in both versions: six consecutive months after entitlement opens, excluding the departure month. The French expressly covers departure before or after entitlement opens. No timing defect was found.
- **No other wrong or missing fields.** The remaining conditions, amounts, formulas, override targets and directions, and definition links track the packet.

The contestable verdicts are findings for the verification record, not proposed edits. Corrections belong in a separate rules PR.

## Mechanical layers

- `python3 tools/check_golden.py --committed-only`: **PASS**; all committed expectations reproduced.
- `python3 tools/check_counts.py`: **PASS**; counts agree with recountable CSVs.
- `tools/accounting.py`: 2 flags, both adjudicated false positives already documented in the main block notes: `OASPAY-2-APPLICANT` T1 (`deemed` describes applications deemed under other provisions) and `OASPAY-8-1A` D1 (`prescribed` is used by the separate 8-1B limb). No accounting vars file exists for this block.
- Comparator accounting and boundary checks: **not applicable**; 0 typed formula rules.
- `lake build CaLaw`: **PASS** (LeanLawBar lake shim; 91 jobs completed successfully).

## Against prior runs

The prior same-family run's raw verdicts are not committed, so exact field-level comparison is unavailable. This run newly records the s. 8(2) scope concern and the bilingual effect in ss. 9(2) and 9(4) as contestable. It re-examines French, which the prior run says it checked; case law, guidance divergence, provisions outside the closure, and later versions remain unchecked.

## Not checked

- Case law.
- Guidance divergence.
- Provisions outside the closure, including the Old Age Security Regulations and related Parts of the Act.
- Versions after the pinned date.

French version was checked for every rule.

## Jurisdiction and priority intersections

No direct CBCA or provincial Securities Act intersection was identified. Corporate tax, ETA, BIA, and Criminal Code issues are outside this block; the separate ITA tax treatment of OAS benefits is outside these payment lifecycle provisions.

## Evidence

- **Raw verdict file:** [openai-codex-gpt-6-luna-2026-12-12.json](openai-codex-gpt-6-luna-2026-12-12.json)
- **Registry entry:** appended to `oas-pension-payment.verifications`.
- **Rules judged:** unchanged by this verification.
