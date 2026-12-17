# Independent blind second reading — Criminal Code mental-disorder enforcement rules

- **Reader:** independent blind second reader; OpenAI Codex (GPT-6 Luna)
- **Date:** 2026-12-16
- **Export:** `results/cc-mental-disorder-enforcement-rules.json`
- **Export SHA-256:** `df827c21550c6a90e71bcb07dd5d2f7c0be6f78566b33c6f8e60101416dd4dcd` (matched)
- **Pinned source:** Justice Canada `laws-lois-xml`, commit `855cdfc65207a6906c414e09a77d7f93267c5356`; C-46 English and French PIT 2026-07-18.
- **Sources present and read:** `src-data/laws-lois-xml/eng/acts/C-46.xml` and `src-data/laws-lois-xml/fra/lois/C-46.xml`; both were present and parsed in full. The complete bilingual scope, ss. 672.9–672.95, was read. `docs/rule-shape.md` was read in full.

## Tally

All 15 rules were reviewed across seven legal-record dimensions: identifier/provision, kind, actor, statement, conditions, override edges, and quote/source. **105/105 reviewed; 0 unresolved field-level defects.** Section designation and uniform exported record shape were also checked. Every quote and every override `words` phrase is an exact substring of its operative English section text. The export contains 15 uniform records.

| Rule | 7/7 dimensions |
|---|---:|
| `CC-672.9` | 7/7 |
| `CC-672.91` | 7/7 |
| `CC-672.92-1` | 7/7 |
| `CC-672.92-2` | 7/7 |
| `CC-672.92-3` | 7/7 |
| `CC-672.92-4` | 7/7 |
| `CC-672.92-5` | 7/7 |
| `CC-672.93-1` | 7/7 |
| `CC-672.93-1.1` | 7/7 |
| `CC-672.93-2` | 7/7 |
| `CC-672.93-2-NOTICE` | 7/7 |
| `CC-672.94` | 7/7 |
| `CC-672.94-DUTY` | 7/7 |
| `CC-672.95-a` | 7/7 |
| `CC-672.95-b` | 7/7 |

## Findings

- The s. 672.93(1) release exception is stated in the rule's statement and conditions. It does not need an override edge back to itself; no override edge is warranted for that exception. This resolves the self-target defect.
- Subsection 672.92(5) is accurately represented as the conditional fallback: where the justice described in subsection (3) or (4) is not available within 24 hours after arrest, the accused must be taken before a justice as soon as practicable. The conditions preserve both triggering routes. Its exception edges point to subsections (3) and (4), whose destination and timing requirements the fallback qualifies. No self-target edge is warranted.
- The English and French s. 672.92(5) formulations are represented with the wording difference reserved: English says “a justice”; French says “un tel juge de paix” (such a justice). This reading does not resolve the jurisdictional implication.
- The two s. 672.94 records accurately split the power to exercise listed powers from the duty to perform listed duties. Their shared “as if” phrase supports each deeming edge. The French text expressly includes “à l’égard de l’accusé”; the English text does not expressly state that scope phrase. The export reserves that bilingual issue.
- All 15 rule quotes and all 5 override-edge `words` values are exact substrings of the operative English source section. No quote or edge-substring defect found.

## Checked limitations

This is a source-text and rule-shape reread, not an adjudication of case-law meaning. The export itself reserves the identified bilingual wording questions (including “disposition”/“décision”, “justice”/“juge de paix”, and the s. 672.94 scope phrase); those remain unresolved here. Definition-link closure, Lean compilation, and external legal authorities were not part of this second reading. No issue was found that warrants adding an override edge.
