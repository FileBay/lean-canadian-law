# Verification runs

One folder per block, one pair of files per run:

```
verifications/<block-id>/<model-family>-<YYYY-MM-DD>.md
verifications/<block-id>/<model-family>-<YYYY-MM-DD>.json
```

- `<block-id>` is the block's stable ID in docs/rules-blocks.json
  (for example `ita-cwb`).
- `<model-family>` is the family and version that made the run,
  lowercased with hyphens (for example `google-gemini-4-neon`
  or `anthropic-claude-sonnet-4-5`), and `<YYYY-MM-DD>` is the
  run's date, so a file reads
  `google-gemini-4-neon-2026-12-09.json`.
- The `.json` file holds the raw per-rule verdicts in the output
  format of docs/lawyer-agent.md (run header, per-field verdicts
  with anchored reasons, gap calls, escalations, guidance notes,
  not-checked list). Keep the raw verdicts whole; do not edit a
  filed run. A later run is a new pair of files.
- The `.md` file is the human summary of the same run: block,
  model family and version, date, source version (the
  consolidation checked against), scope (rules and fields
  judged), defect counts by field and class, the disagreement
  list against earlier runs, the not-checked list, and the
  bottom line.

Every filed run is also recorded in the block's `verifications`
array in docs/rules-blocks.json (see docs/lawyer-agent.md for
the entry shape). The registry entry points at these files as
its artifact.
