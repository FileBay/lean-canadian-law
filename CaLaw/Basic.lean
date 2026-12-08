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
    Cross-references are (site, target, position) triples, split the
    way the LIMS XML splits them. The position is the target's place
    in the list it must be found in: the instrument's own section
    labels for `internalRefs`, the same language's chapter index
    for `externalRefs`, the instrument's defined terms for
    `defRefs`. A target that is not in its list carries the length
    of the list as its position, which is out of range.
    - `internalRefs`: `XRefInternal`, target is a section label in
      this instrument.
    - `externalRefs`: `XRefExternal`, target is the `link` chapter
      of another instrument, or `""` when the tag carries no link.
    Keeping the position beside the target lets the kernel check
    resolution with one list lookup and one string comparison per
    reference. The scan form (search the whole list per reference)
    ran out of memory on the Criminal Code's external references
    and on the Income Tax Act's definition references (measured,
    Dec 8, 2026). The generator assigns the position; each check
    below proves the assignment right or wrong against the list
    itself, in Lean.
    - `defRefs`: `DefinitionRef`, target is a defined term.
    A site is `"ctx:label"` of the citing section, or `"frontmatter"`
    for references before the first section. -/
structure Instr where
  chapter : String
  title : String
  sections : List Section
  defs : List String
  internalRefs : List (String × String × Nat)
  externalRefs : List (String × String × Nat)
  defRefs : List (String × String × Nat)
  deriving DecidableEq, Repr

/-- The flat list of section labels of an instrument. -/
def labels (i : Instr) : List String :=
  i.sections.map fun s => s.label

/-- Internal references that point at no section of this instrument:
    the position carried by the reference must hold exactly the
    label it names in the instrument's label list. An empty list
    is a pass. Proved per instrument in the shards. -/
def internalFaults (i : Instr) : List (String × String) :=
  let ls := labels i
  i.internalRefs.filterMap fun r =>
    if ls.get? r.2.2 == some r.2.1 then none else some (r.1, r.2.1)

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
    instrument: the position carried by the reference must hold
    exactly the term it names in the instrument's defined-term
    list. A term defined in another instrument (for example the
    enabling Act of a regulation) is a fault here by design:
    this check is local scope only. Proved per instrument. -/
def defRefFaults (i : Instr) : List (String × String) :=
  i.defRefs.filterMap fun r =>
    if i.defs.get? r.2.2 == some r.2.1 then none else some (r.1, r.2.1)

end CaLaw
