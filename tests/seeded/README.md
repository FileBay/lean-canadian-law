# Seeded-defect fixtures (Unit 1+2 proof run)

This directory holds the generator and runner for the
seeded-defect proof recorded in
`results/seeded-defects-2026-12-09.json`. It holds no law.

- `make_seeded.py` builds four copies of the Canada Workers
  Benefit slice (rules JSON and Lean definitions), each with
  one deliberate defect in rule CWB-122.7-2-single: a flipped
  comparator (S1), a threshold shifted by one unit (S2), a
  threshold shifted by a factor of 100 (S3), and a dropped
  formula floor (S4). Output goes to a scratch directory
  outside the shipped tree.
- `run_seeded.py` runs comparator accounting, the existing
  Layer 1 accounting, and the boundary suite against each
  seeded copy, and writes the measured catch table.

The seeded copies are never imported by `CaLaw.lean`, never
built by CI, and must never be treated as statements of law.
