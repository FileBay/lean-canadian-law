import CaLaw.Rules

/-!
# CaLaw.Semantics.Benefits: Old Age Security pilot (oas-pension)

Status at ac31ac8: UNBOUND.

The Part II spec names `rule_OASP_7_2`, `rule_OASP_7_3`, and
`fullPensionRatchet` as the pilot targets. None of them exists in
this repository: there is no OasPensionEligibilityAmount module,
and the `oas-pension` block (Old Age Security Act Part I, ss. 3-9)
is `unclaimed` in docs/rules-blocks.json. The OAS modules that do
exist (OasGis, OasGeneralRecovery) cover Parts II and IV, not s. 7.

This file therefore carries only the reference side, written from
the pinned statutory text (snapshot 855cdfc; see
semantic/interpretations/oas-7.json):

- EN s. 7(3): the amount payable "shall be not less than" the
  amount payable for the preceding three-month period.
- FR s. 7(3): subsection (2) "ne s'applique pas" where the
  adjustment would decrease the pension, so the previous amount
  stands.

Both readings give the floor term below. No correspondence to a
Lean formalization is claimed, because there is none to check.
When the oas-pension block is encoded, this reference is the
interpretation its s. 7 rules must be bound to.
-/
namespace CaLaw.Semantics

open CaLaw.Rules

/-- Reference only, from s. 7(3) EN and FR: the pension after the
    quarterly adjustment is the greater of the indexed amount and
    the previous amount. `indexed` is an input here; the s. 7(2)
    CPI ratio and the regulation-prescribed manner of adjustment
    are not formalized. -/
def oasFloorReference (indexed previous : Amount) : Amount :=
  amountMax indexed previous

end CaLaw.Semantics