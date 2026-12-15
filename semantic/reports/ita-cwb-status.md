# Canada Workers Benefit semantic status

Twenty-two of 42 encoded records have a scoped proof. The latest six cover claimant coordination and bankruptcy under subsections 122.7(5), (10) and (11). Each proof declares its inputs and scope. The table describes the scope of each successful binding and the work left on the other records.

## Open interpretation questions

Both language versions of subsection 122.7(3) permit the D(b) predicate to hold through an eligible dependant and D(c) to hold through a disability-eligible spouse. Lean proves the two literal predicates and the precise overlap. The choice of amount for that combination remains open.

The ineligible-individual definition also needs bilingual adjudication on counting separate enrolment periods. The eligible-individual theorem takes a supplied ineligibility finding.

In the eligibility and benefit arithmetic batch, Astra 6.3 Light was requested for these difficult readings. The Codex account did not expose the model and the API credential had expired. The escalation returned no review.

## Rule inventory

| Rule | Scope or remaining work | Status |
|---|---|---|
| `CWB-D-ANI` | Needs executable income construction and cross-reference inputs. | Unverified |
| `CWB-D-COHAB` | Needs relationship and separation timing, with explicit spouse eligibility. | Unverified |
| `CWB-D-DEI` | Needs executable institution and student definitions. | Unverified |
| `CWB-D-EDEP` | Needs executable child, parent and dependant definitions and claimant assignment. | Unverified |
| `CWB-D-EIND` | Eligible individual predicate over supplied residency, ineligibility, year-end age, partner and parent findings. | Verified at stated scope |
| `CWB-D-ESPOUSE` | Needs relationship and separation timing, with explicit spouse eligibility. | Unverified |
| `CWB-D-IIND` | English explicitly totals enrolment weeks. French uses a period formulation. Adjudicate treatment of separated periods. | Open interpretation |
| `CWB-D-ROI` | Needs an executable filing predicate and excluded return types. | Unverified |
| `CWB-D-WI` | Needs executable income construction and cross-reference inputs. | Unverified |
| `CWB-D-COHAB-1226` | Needs relationship and separation timing, with explicit spouse eligibility. | Unverified |
| `CWB-D-DEI-1186` | Needs executable institution and student definitions. | Unverified |
| `CWB-D-QSTUD-1186` | Needs executable institution and student definitions. | Unverified |
| `CWB-D-CHILD-252` | Needs executable child, parent and dependant definitions and claimant assignment. | Unverified |
| `CWB-D-PARENT-252` | Needs executable child, parent and dependant definitions and claimant assignment. | Unverified |
| `CWB-122.7-1.1` | Needs executable election and saving provisions. | Unverified |
| `CWB-122.7-1.2` | Needs executable election and saving provisions. | Unverified |
| `CWB-122.7-1.3a` | Adjusted net income arithmetic once the claimant has been selected as the strictly lower earner. | Verified at stated scope |
| `CWB-122.7-1.3b` | Adjusted net income arithmetic once the spouse has been selected as the lower earner or the working incomes tie. | Verified at stated scope |
| `CWB-122.7-2-single` | Arithmetic correspondence of benefit2Single to the independent s. 122.7(2) single-branch reference formula, for all Amount inputs. Nothing else: not eligibility, not s. 122.7(5), not the family branch, not the disability supplement. | Verified at stated scope |
| `CWB-122.7-2-family` | Family arithmetic under A(b) and B(b), with both household totals and a zero floor. | Verified at stated scope |
| `CWB-122.7-3a` | Disability supplement arithmetic with neither an eligible spouse nor an eligible dependant. Also verifies the literal branch predicate on supplied qualification facts. | Verified at stated scope |
| `CWB-122.7-3b` | Disability supplement arithmetic under D(b), using claimant working income and applicable household adjusted net income. Also verifies the literal branch predicate on supplied qualification facts. | Verified at stated scope |
| `CWB-122.7-3c` | Disability supplement arithmetic under D(c), using the 7.5 percent household phase-out. Also verifies the literal branch predicate on supplied qualification facts. | Verified at stated scope |
| `CWB-122.7-5a` | For the base benefit, an agreement between the two otherwise eligible spouses restricts eligibility to the agreed claimant. | Verified at stated scope |
| `CWB-122.7-5b` | For the base benefit, when two otherwise eligible spouses have no agreement, only the designated claimant qualifies under this restriction. | Verified at stated scope |
| `CWB-122.7-10a` | When at least two distinct eligible individuals could count the same child, their agreement assigns that child only to the agreed claimant. | Verified at stated scope |
| `CWB-122.7-10b` | When at least two distinct eligible individuals could count the same child and there is no agreement, the Minister’s designation restricts the child to one claimant. | Verified at stated scope |
| `CWB-122.7-11a` | Within this subdivision the bankruptcy calendar year replaces the ordinary taxation-year reference, except in subsection (11) itself. | Verified at stated scope |
| `CWB-122.7-11b` | For the December 31 period, include the January 1 period’s working income and adjusted net income in their respective totals where subsection (11) applies. | Verified at stated scope |
| `CWB-122.7-12a` | Needs post-death changes to residency, age, partnership and filing facts. | Unverified |
| `CWB-122.7-12b` | Needs post-death changes to residency, age, partnership and filing facts. | Unverified |
| `CWB-122.7-12c` | Needs post-death changes to residency, age, partnership and filing facts. | Unverified |
| `CWB-122.7-12d` | Needs post-death changes to residency, age, partnership and filing facts. | Unverified |
| `CWB-122.71` | Needs an agreement input and replacement evaluator. Province-specific amounts depend on the agreement. | Unverified |
| `CWB-122.72-1` | One sixth of the supplied total of the preceding-year base benefit and disability supplement. | Verified at stated scope |
| `CWB-122.72-2` | The unconsolidated current payment must be strictly below $33 and the statutory reasonable-expectation finding for all later specified months must hold. | Verified at stated scope |
| `CWB-122.72-3a` | When consolidation applies, the current specified month receives its original amount plus all later specified amounts. | Verified at stated scope |
| `CWB-122.72-3b` | A full consolidation preserves the original amounts for subsection (3) and eliminates the duplicate later amounts in the deemed-paid ledger. The ledger stays as supplied if the gate is false. | Verified at stated scope |
| `CWB-122.72-4` | The ordered schedule is July and October of the given taxation year, then January of the following year. | Verified at stated scope |
| `CWB-122.72-5` | Any of the three statutory findings disqualifies the individual for the specified month, including confinement of at least 90 days in the taxation year if it started by the first day of the specified month. | Verified at stated scope |
| `CWB-122.72-6` | The counterfactual payment finding and the qualifying event determine the notifier and the month before whose end notice is due. December rolls into January of the following year. | Verified at stated scope |
| `CWB-122.72-7` | Recompute the prior-year benefit without the eligible spouse when that spouse is disqualified under subsection (5) for the same specified month, then take one sixth. | Verified at stated scope |

## Model cost

### Eligibility and benefit arithmetic batch

GPT-6.2 Sol ran at medium reasoning. The amounts below use the session token counter through completion of the local proofs and status report and [OpenAI Standard short-context API prices](https://developers.openai.com/api/docs/pricing/). They estimate API-equivalent spend in USD. Codex subscription credits and GitHub Actions costs are outside the estimate.

| New verified rules | Uncached input tokens | Cached input tokens | Output tokens | Estimated USD | USD per new verified rule |
|---:|---:|---:|---:|---:|---:|
| 7 | 133,197 | 2,575,935 | 8,780 | $0.6118 | **$0.0874** |

Both Astra requests failed before inference and returned no billable token usage. The denominator excludes the two CWB rules already verified on main.

### Advance-payment batch

GPT-6.2 Sol ran at medium reasoning. The session counters cover the prior PR merge, implementation, and local verification of this batch through generation of the coverage report. The same Standard API rates apply, with reasoning included in output tokens. The estimate excludes GitHub Actions and subsequent review.

| New verified rules | Uncached input tokens | Cached input tokens | Output tokens | Estimated USD | USD per new verified rule |
|---:|---:|---:|---:|---:|---:|
| 7 | 34,979 | 4,624,185 | 12,329 | $0.6557 | **$0.0937** |

### Claimant coordination and bankruptcy batch

GPT-6.2 Sol ran at medium reasoning. The cumulative session counters cover the prior PR check and merge, implementation and local verification through this coverage snapshot. The same Standard API rates apply, with reasoning included in output tokens. The estimate excludes GitHub Actions and subsequent review.

| New verified rules | Uncached input tokens | Cached input tokens | Output tokens | Estimated USD | USD per new verified rule |
|---:|---:|---:|---:|---:|---:|
| 6 | 34,574 | 12,477,671 | 14,734 | $1.4643 | **$0.2440** |
