# cc-appeals-indictable-powers: second reading, 17 Dec 2026

Same-family second reading. The drafter and every reader are Anthropic Claude (claude-opus-5-5, Claude Code). Each reader was a fresh agent given only the draft rules (the results JSON), the English and French text of Criminal Code ss. 686 to 690, docs/rule-shape.md and docs/error-patterns.md, which it worked through as a checklist. Source: Justice Canada laws-lois-xml commit 855cdfc65207a6906c414e09a77d7f93267c5356, eng/acts/C-46.xml and fra/lois/C-46.xml (lims:pit-date 2026-07-18, current-date 2026-07-21).

| Round | Scope | Fields | Wrong | Defensible |
| --- | --- | --- | --- | --- |
| 1 (reader A) | s. 686(1) to (4) and (6) to (8), 17 rules | 153 | 1 | 4 |
| 1 (reader B) | s. 686(5) to (5.2) and ss. 687 to 689, 31 rules | 279 | 6 | 17 |
| 2 | 12 revised rules, all fields | 108 | 8 | 4 |
| 3 | 12 revised rules, all fields | 108 | 0 | 5 |

## Wrong findings, all applied

| Round | Rule | Field | Correction |
| --- | --- | --- | --- |
| 1 | CC-686-1-d | overrides | The subjectTo edge to s. 672.45 removed: borrowing the trial court's powers is not an override (error pattern 94). |
| 1 | CC-687-1-b | statement, conditions | "Unless the sentence is one fixed by law" limits only the duty to consider fitness, not the power to dismiss; removed from the power rules. |
| 1 | CC-686-5-b, -5-d, -5.01-b, -5.01-d | conditions | The "unless the court of appeal directs" carve-out added as a condition (error patterns 30 and 45). |
| 2 | CC-686-4-b-ii, -5.01-b, -5.01-d | conditions | The French-English difference recorded in the condition as well as the statement (error patterns 24 and 76). |
| 2 | CC-686-5.01-b, -5.01-d | statement | The French quoted exactly ("sauf ordonnance contraire de la cour d'appel" and "de la Cour d'appel"). |
| 2 | CC-686-5-b, -5-d | overrides | The "Subject to subsection (5.01)" edges point at the encoded (5.01) paragraphs (error pattern 52); the same change on CC-686-5-a and -5-c. |
| 2 | CC-687-1-a | conditions | "Within the limits prescribed by law for the offence" as a condition (error pattern 32). |

## Defensible findings taken up

- CC-686-4-b-ii records that the French has no "but for the error in law".
- CC-688-2-a, -2-b and -2-c name the appellant in custody and represented by counsel as actor; CC-688-2-a names the hearing of the appeal as its proceeding.
- CC-688-4's notwithstanding edge targets the fact of the appellant's absence, not s. 688(1).

## Defensible findings not taken up

- The mode-of-new-trial rules of s. 686(5) and (5.01) stay definitions with actor "the Act"; the court of appeal's power to direct the original judge is a condition, not a separate rule.
- CC-686-1-b-iv and CC-686-7 keep notwithstanding edges that target facts (a procedural irregularity; the propriety of the verdict).
- CC-688-2-b and -2-c keep exception edges to s. 688(1), which is "Subject to subsection (2)"; the notes say s. 688(1) covers only the hearing of the appeal.
- CC-688-4 stays a power rather than a saving.
- The French opening of s. 686(5.01), "S'agissant de procédures criminelles au Nunavut", has no English counterpart; it covers the same cases as the English trigger (the Court of Appeal of Nunavut orders the new trial), so it is recorded here only.

## French version

Encoded on the shared meaning and recorded in the rules:
- s. 686(4)(b)(ii): the French has no "but for the error in law"; the rule keeps the English limit.
- s. 686(5.01)(b) and (d): the French says "sauf ordonnance contraire de la cour d'appel" / "de la Cour d'appel" (unless the court orders otherwise); the rules keep the English direction to the original judge.

Other recorded differences, none changing a rule:
- s. 686(1)(b)(iii): the French "aucune erreur judiciaire grave" places the qualifier on miscarriage of justice.
- s. 686(5.1): the French has no paragraphs and reads "un juge sans jury ou un juge" for "a judge without a jury or a provincial court judge".
- s. 688(3): the English "case of argument" is a slip the French "cause ou plaidoirie" corrects; the rule says "case or argument".
- s. 689(1): minor wording.

The verdict files of this directory hold every finding with its reason.
