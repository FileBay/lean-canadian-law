/-!
# CaLaw.Basic: core types for formalised Canadian federal law

Mirrors the shape of Lexifina's `lean-us-law`: the law as plain Lean
values, faults as data, checks as decidable functions whose results
are proved in the generated shards. Core Lean only, no Mathlib.
-/

namespace CaLaw

/-- One numbered subdivision inside a section.
    Encoded as `"kind:label"`, for example `"ss:(1)"` for a subsection,
    `"p:(a)"` for a paragraph, `"def:Act"` for a definition.
    Kinds: ss, p, sp, cl, scl, sscl, def, cont, contp, contsp. -/
abbrev Sub := String

/-- One section of an instrument.
    `ctx` is `"body"` or `"schN"` for the Nth schedule. Schedules
    restart numbering at 1, so a section's identity is the pair
    (ctx, label), never the label alone. -/
structure Section where
  ctx : String
  label : String
  subs : List Sub
  deriving DecidableEq, Repr

/-- One consolidated instrument (Act or regulation) as structural data.
    Cross-references are (site, target) pairs, split the way the LIMS
    XML splits them:
    - `internalRefs`: `XRefInternal`, target is a section label in
      this instrument.
    - `externalRefs`: `XRefExternal`, as (site, chapter, index)
      triples. The chapter is the `link` attribute, or `""` when the
      tag carries no link. The index is the chapter's position in the
      same language's chapter index (`CaLaw/Index.lean`), or the
      length of that index when the chapter is not in it. Keeping the
      index beside the chapter lets the kernel check resolution with
      one list lookup and one string comparison per reference, instead
      of a scan of the whole index per reference: the scan version ran
      out of memory on the Criminal Code (measured, Dec 8, 2026).
    - `defRefs`: `DefinitionRef`, target is a defined term.
    A site is `"ctx:label"` of the citing section, or `"frontmatter"`
    for references before the first section. -/
structure Instr where
  chapter : String
  title : String
  sections : List Section
  defs : List String
  internalRefs : List (String × String)
  externalRefs : List (String × String × Nat)
  defRefs : List (String × String)
  deriving DecidableEq, Repr

/-- The flat list of section labels of an instrument. -/
def labels (i : Instr) : List String :=
  i.sections.map fun s => s.label

/-- Internal references that point at no section of this instrument.
    An empty list is a pass. Proved per instrument in the shards. -/
def internalFaults (i : Instr) : List (String × String) :=
  let ls := labels i
  i.internalRefs.filter fun r => !(ls.contains r.2)

/-- External references that do not resolve against the federal
    chapter index of the same language: the index position carried
    by the reference must hold exactly the chapter it names. A
    missing `link` is the empty string with an out-of-range index,
    so it is always a fault here. Proved per instrument in the
    shards. The generator assigns the index; this check proves the
    assignment right or wrong against the index itself, in Lean. -/
def externalFaults (chapters : List String) (i : Instr) : List (String × String) :=
  i.externalRefs.filterMap fun r =>
    if chapters.get? r.2.2 == some r.2.1 then none else some (r.1, r.2.1)

/-- Definition references whose term is not defined in this same
    instrument. A term defined in another instrument (for example
    the enabling Act of a regulation) is a fault here by design:
    this check is local scope only. Proved per instrument. -/
def defRefFaults (i : Instr) : List (String × String) :=
  i.defRefs.filter fun r => !(i.defs.contains r.2)

end CaLaw
