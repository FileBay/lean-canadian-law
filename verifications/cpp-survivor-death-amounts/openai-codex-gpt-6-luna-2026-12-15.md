# Cross family verification: `cpp-survivor-death-amounts`

- **Claim:** #1007; statement hash `stmt-13410e81`
- **Reviewer of record:** independent cross-family lawyer agent, OpenAI Codex (`gpt-6-luna` runner)
- **Date:** 2026-12-15
- **Source version:** Canada Pension Plan (C-8), English and French Justice Laws XML, consolidation stage 2026-11-13 (`lims:pit-date="2026-10-31"`); source snapshot commit `37bd482b1bbcff2da542853f6b14c7cf5b6f836f`
- **Drafter:** Anthropic Claude (Claude Opus 5.5), identified by the `who` field of main's 2026-12-13 second-reading registry entry as the same family as the drafter. This run is cross-family.

## Scope and method

Reviewed all 38 rules and all eight fields per rule (304 field verdicts), with the official EN and FR text for CPP ss. 46(5), 57, 58 and 70.1(9), the block's stated definition closure and named gaps, its override neighbourhood, and `docs/error-patterns.md`. Each rule's bilingual meaning was compared. The full raw verdicts are in [the JSON record](openai-codex-gpt-6-luna-2026-12-15.json).

The block agent brief endpoint showed a blank scope and statement hash `stmt-b0baf188`. Per the task instruction, the main branch registry controls this run's scope and hash: the registry lists the amounts scope and `stmt-13410e81`.

## Findings

- **Overrides:** 9 rule-field findings with 25 missing edges (error patterns 18, 52 and 54). `CPP-46-5` omits exception edges to ss. 46(3), (3.1) and (4); `CPP-57-3`, `CPP-58-3.3` and `CPP-58-3.6` omit the s. 51 deeming edge where the year reference is read as the contributor's death year; `CPP-58-2-A` through `CPP-58-2-D` omit exception edges for the statutory exclusions of ss. 46(3)–(6) and, in (a) and (c), ss. 46(3.1)–(6); `CPP-58-5` omits an exception edge for the excluded provincial plan restrictions. Because s. 46(5) is encoded in this block, its edge must be represented as an encoded target in the relevant ranges.
- **Formula:** `CPP-46-5` is contestable. Its formula uses a zero floor, while the provision states only “the amount remaining when that basic monthly amount is reduced by the product.” The text gives no express floor. The raw record states both readings and the issue requiring adjudication.
- **Other fields:** no wrong fields. Kind, actor, statement, conditions, amounts, formulas, and definition links were otherwise verified as recorded in the JSON.
- **Bilingual:** 32 rules agree; six show textual divergence with shared meaning: `CPP-46-5`, `CPP-58-1-A`, `CPP-58-3.1`, `CPP-58-3.4`, `CPP-58-6`, and `CPP-70.1-9`. No unresolved divergence.
- **Escalation:** The s. 70.1(9) English singular versus French plural was resolved from the French phrase “ceux qui devaient être payés” (“those amounts”): the prior-payment floor applies to both pension amounts using their corresponding earlier amounts. The s. 46(5) zero-floor question remains contestable.

## Prior run comparison

The earlier Gemini cross-family run identified missing override fields in `CPP-57-3`, `CPP-58-3.3`, `CPP-58-3.6` and `CPP-58-2-A` through `CPP-58-2-D`; all are sustained. Its five bilingual divergence locations match this run. This run additionally finds the three s. 46(5) adjustment-factor edges and the s. 58(5) provincial-plan exception edge. It also records the s. 46(5) floor as contestable, where the earlier run marked it okay.

## Mechanical evidence

- `python3 tools/check_golden.py --committed-only`: passed; 0 faults moved to the table class.
- `python3 tools/check_counts.py`: passed.
- `rg` check found no `sorry` or `native_decide` in `CaLaw/` or `Rules/`.
- `tools/accounting.py`: 38 rules, two flags; both are the documented false positives for “subject to the limitation” in ss. 57(2)(c)(ii) and 58(4), identified in the registry as not overrides.
- `tools/comparators.py`: 31 formula rules, 14 flags; all are the documented comparator/floor interpretation items in the registry.
- `tools/boundary.py`: generated 62 theorems over 31 formula rules. The registry reports the committed suite passing.
- Targeted Lean evaluation and `lake build CaLaw` are pending because the LeanLawBar shim is waiting for the shared lake build slot. They must complete successfully before filing this PR.

## Not checked menu

- French version: **checked** for every rule.
- Case law: not checked.
- Guidance divergence: not checked.
- Provisions outside the closure: not checked, other than gap calls recorded per rule.
- Versions after the pinned consolidation: not checked.

No intersection with the CBCA or provincial Securities Acts was identified; this is a federal Canada Pension Plan block.

These are verification findings only. The rules being judged are unchanged; any fixes belong in a separate pull request.
