# Changelog

## v0.2.0-data (Dec 9, 2026)

The correction release. Four modeling errors reported by Advocatus (Narrative Control), plus the findings of a retroactive model audit, fixed in the generator and the whole corpus regenerated. Sections 269,084 (of which 38,739 repealed placeholders), subdivisions 972,401, references checked 186,888, proved dangling references 132, duplicates 6, divergences 13, definition faults 5,631 at local scope and 4,315 at Act-family scope. Full account with old and new numbers side by side: CORRECTIONS.md.

## Contribution system and CI (Dec 9, 2026)

CONTRIBUTING.md added: contributions change the generator or the hand-written core, never the generated files; layout changes start as one-page proposals; the public surface and the version-tag scheme are written down. GitHub Actions added (.github/workflows/lean.yml): library build, sorry/native_decide scan, golden corpus check on committed files, counts-to-CSV agreement, and a smoke set of shards. CI is not a full-corpus proof; the full shard verification stays the recorded local run in results/build-log.txt.
