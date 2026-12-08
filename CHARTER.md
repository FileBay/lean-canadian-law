# Steward charter and run record: Lean Canadian Law

## The job Richardson approved

Dec 8, 2026: "use steward and do it to completion and start a repo.
Make sure it has a proper readme! then prepare a comment post on
[two X posts] 'here's the Canadian version: <with the link to the
repo>' when it's fully done and complete. I'll review the repo
before you post it. Make sure to have incredible branding with
canadian flag and maple leaf."

Hard gates from that instruction:

- Nothing is posted to X in this run. Two reply drafts are prepared
  in a file outside the repo. Richardson reviews the repo first.
- Creating and pushing the GitHub repo is authorized.
- No other external action: no email, no other posts.

## Scope

The structure layer and the reference-proof layer of Lexifina's
method, for Canadian federal law:

- every English Act (973) and regulation (4,901), and the French
  mirror (973 and 4,901), as generated Lean values
- the Constitution Act, 1867, the Canada Act 1982 (U.K.), and the
  Constitution Act, 1982 including the Charter, from the separate
  official HTML source
- kernel-proved reference checks per instrument (internal, external,
  definition references)
- executable checks for duplicate designations and for
  English/French structural divergence
- a generated results folder, a full build record, branding, README

Out of scope, queued with reasons in the README Limits section:
the typed rules layer, meaning-level English/French comparison,
untagged plain-text references, tracing faults to amending laws,
bill linting, the French constitutional text (source would not
download from this network; retried, see unit record).

## Completion predicate

The run is done when all of these hold, checked by an independent
verifier and a judge in fresh context:

1. The generator converts the official XML for every instrument,
   EN and FR, with part/schedule context in section identity.
2. The Constitution is included from its official source, with
   provenance stated.
3. Reference checks are proved in Lean per instrument, with an
   exact fault list per instrument. Kernel proofs and executable
   checks are never blurred.
4. results/ holds the full generated fault lists and counts.
5. The library builds and every shard checks from a clean state:
   no sorry, no extra axioms.
6. Branding files exist under assets/ and the SVGs render.
7. README.md states the real generated counts, the method, the
   results, the build, the reproduction steps, the sources, and
   the honest limits.
8. The two X reply drafts exist outside the repo. Nothing posted.

## Unit record

- Generator: PASS. 11,748 instruments, 266,332 sections,
  987,199 subdivisions, 207,638 tagged references, 128 shards.
  Design notes: sections chunked at 250 per def (one literal for
  the Criminal Code overflowed the elaborator stack); the external
  check carries each chapter's index position (a full index scan
  per reference ran out of memory on the Criminal Code, measured;
  the position form checks the same fact and the whole Criminal
  Code shard checks in about 91 seconds).
- Constitution: PASS for the English text (155 + 4 + 65 sections,
  no repeated designation, proved). French text: QUEUED, the
  Justice Laws server closed the connection on every French
  fetch attempt from this network (3 URL forms tried, plus the
  English path pattern). Stated in the README.
- References: PASS, kernel-proved per instrument, exact fault
  lists. Faults: internal 2,652; external 30,537 (no link 25,439,
  gazette 4,354, const 542, not in index 202); definition
  references, local scope, 10,441.
- Results: PASS, all generated. Duplicates 840 (executable).
  Divergences 3,329 rows (executable).
- Build: see results/build-log.txt for the run record.
- Branding: PASS. Maple leaf, flag, banner (SVG and 1280x640 PNG),
  favicon. Rendered with cairosvg and inspected.
- README: PASS, with the limits section naming every queued item.
- X drafts: PASS, file only, outside the repo. Nothing posted.

## Fix cycles

- Index list literal (5,875 chapters) hit the elaborator recursion
  limit: fixed by chunking the index into 400-chapter parts.
- Instrument literals overflowed the elaborator stack on the
  Criminal Code: fixed by chunking sections and references at
  250 per def.
- External check by index scan ran out of memory (exit 137,
  measured twice): fixed by the index-position form of the check.
- Definition-reference check by scan timed out and ran out of
  memory on the Income Tax Act (1,158 references against about
  1,300 defined terms, s. 248 alone holds over 1,300 subdivisions):
  fixed by extending the position form to all three checks
  (internal, external, definition references). After the change
  the Income Tax Act shard checks in about two and a half minutes.
- Section chunking by count (250) still overflowed on the Income
  Tax Act: fixed by chunking sections on an item budget (2,000
  sections-plus-subdivisions per chunk def).
- Two heavy shards failed when checked two at a time in an early
  build (memory contention), and passed sequentially. The final
  build log records the run that counts.
- External fault count was inflated by spelling variants in link
  attributes (`C.R.C.,_c._945` vs `C.R.C., c. 945`, `SOR-87-19`
  vs `SOR/87-19`): fixed by generator-side canonicalization,
  documented in the README. Faults fell from 50,155 to 30,537;
  the remaining not-in-index count is 202.
- Constitution parser missed sections made only of subsections
  (1867 s. 29, 1982 s. 52 and others): fixed by scanning the
  page's own sectionLabel anchors. Final counts match the known
  structure of both Acts (1867: ss. 1-147 plus 51A, 92A, 93A,
  94A, 90Q.1, 90Q.2, 90S.1, 128Q.1; 1982: ss. 1-61 plus 16.1,
  35.1, 37.1, 54.1).
- Repo creation made a stub initial commit: rebased onto it, the
  scaffold commit sits on top. Repo topics could not be set (the
  fine-grained token gets 403 on the topics endpoint): cosmetic,
  accepted.

## Gaps

- Fixed: all of the fix cycles above.
- Queued: rules layer; meaning-level EN/FR comparison; untagged
  references; fault tracing to amending laws; bill linting;
  French constitutional text. Each is named in the README Limits.
- Accepted: repo topics unset (token permission); the definition
  check's local-scope design (documented, not a defect).
