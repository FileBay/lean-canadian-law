# Fix cycle: instructions for the drafter of a fragment

A separate second reader judged your fragment against the statute. Its
verdict file is named in your task. Apply the corrections to YOUR fragment
file only, then re-run the fragment check until it prints "all checks
pass". Do not edit the verdict file, the checker, or any other file. Do
not commit.

Rules for applying:

1. Apply every correction on kind, actor, statement, conditions, quote
   and formula, after confirming it against the statute text
   (tools/_rp_drafts/text/<label>.readable.txt). If you find the reader is
   wrong on one, do not apply it and say why, quoting the statute.
2. Override corrections:
   - If the override words point at ANOTHER provision, instrument or rule,
     add the edge.
   - If the words are a carve-out inside the provision's own text that
     targets nothing else ("except where ...", "except that, where the
     context so requires ...", "with the exception of ..."), do NOT add an
     edge. Make sure the carve-out is in `conditions` instead. Report it as
     "not sustained: carried as a condition".
3. Where a statement rewrites the statute's "this Part" as a named Part,
   restore it: sections 146 to 146.6 sit in Part I. Write "Part I (the
   text says \"this Part\")".
4. A formula that is a single bare variable states nothing. Set
   `formula=None` on such rules, remove the now-unused name from
   FRAGMENT_VARS, and make sure the statement states the amount in words.
5. Add def_links to definition rules in other fragments where your rules
   rely on those terms. The full list of definition ids is in
   tools/_rp_drafts/definition_ids.txt (id, provision, start of
   statement). Link only where the provision actually uses the term.
6. Items in the verdict's "missing" list: follow the note for your
   fragment in your task.

Report (under 300 words): corrections applied by field (kind / actor /
statement / conditions / overrides / quote / formula), corrections not
sustained with the reason, def_links added (count), the ids of every
rule you changed, and the last line of the check output verbatim.
Statute words are quoted byte-for-byte.
