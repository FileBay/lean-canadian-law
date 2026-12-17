# Source-first expectation comparison — enforcement rules

- **Reviewer of record:** independent source-first reader; OpenAI Codex, GPT-6 Luna. Date: 2026-12-16.
- **Source version:** Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`, Criminal Code C-46 English/French, point-in-time 2026-07-18.
- **Sealed expectations:** `steward-source-only-preseal.md`, SHA-256 `45289a57c0f817c317808a44fd7cc65e83359a1f0fcac851d6aade0da83cd10f`.
- **Compared rule data:** `results/cc-mental-disorder-enforcement-rules.json`, SHA-256 `df827c21550c6a90e71bcb07dd5d2f7c0be6f78566b33c6f8e60101416dd4dcd`.

The seal was prepared in an isolated fresh context from statutory text and `docs/rule-shape.md` only, before its author saw the rules. It was then compared against the regenerated rules and exact pinned English/French XML.

## Results

All six sealed provision groupings match the generated rules' kind, operative trigger, core conditions, and result:

- **672.9:** cross-province execution/service is a permission; the edge deems the process issued in the province of execution/service. The underlying order/disposition is not deemed issued there.
- **672.92(3)–(4):** both appearance duties retain their separate predicates and the arrest-territorial-division destination.
- **672.92(5):** the fallback applies only where the otherwise applicable subsection (3) or (4) appearance duty is triggered and its described justice is unavailable within 24 hours. Exception edges point to both appearance duties. The English/French difference about the fallback justice is expressly reserved.
- **672.93(1):** release remains mandatory absent the specified reasonable-grounds satisfaction. The exception edge preserves that precise condition and does not state a separate detention power.
- **672.94:** receipt of either specified notice triggers the two distinct listed powers/duties; each rule carries the deeming edge, limited to its listed functions. French wording concerning exercise with respect to the accused is retained and its difference from the English formulation remains reserved.

The sealed outcome cases are covered by the respective rule kinds, conditions, exception/deeming edges, and statements. The encoding contains 15 rules, 19 prose conditions, 38 definition links, and 5 edges (2 internal). The sealed expectation proposed an exception edge for s. 672.93(1), but this clause narrows the duty within the same provision and has no distinct target rule. Following the rule-shape contract, the express exception is represented in the statement and conditions rather than as a self-referential edge. The release outcome cases match; no self-edge is emitted. The 672.92(5) French reference is preserved with the jurisdictional consequence reserved. No outcome conflict was found. The pre-existing five golden fact patterns remain separately disclosed as drafted after the initial generator pass; this source-first comparison does not recast them as pre-draft work.
