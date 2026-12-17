import CaLaw.Rules.EiBenefitRepayment

/-!
# Employment Insurance Act Part VII, benefit repayment, sections 144 to 152

References written from the bilingual text of Part VII, and their
correspondence with the generated rules of the ei-benefit-repayment block.

Twelve rules carry a typed condition, and the proofs use the generated
evaluator `evalRuleEiBrCond` on the generated record. Section 145(1) also
carries a typed formula, evaluated by the generated `repayment`. Three
further records have no condition of their own. Their evaluators here read
the record's override edges and compose the generated evaluators of the
rules they refer to.

Whole-dollar income and earnings, the count of weeks and every case fact
are supplied findings.
-/

set_option maxRecDepth 16384

namespace CaLaw.Semantics.EiBenefitRepayment

open CaLaw.Rules CaLaw.Rules.EiBenefitRepayment

abbrev ExactAmount := {a : Amount // 0 < a.den}

/-- The period a record states in months, when its typed condition holds. -/
def monthsWhenApplies (rule : Rule) (caseFacts : EiBrCase) : Option Amount :=
  match rule.amounts with
  | [(_, months)] => if evalRuleEiBrCond rule caseFacts then some months else none
  | _ => none

/-! ## Section 145(1): the repayment and its income threshold -/

namespace Repayment

/-- `benefits` is the total in paragraph (a). Income and the maximum yearly
    insurable earnings are whole dollars, as the generated case records them. -/
structure Input where
  benefits : ExactAmount
  income : Int
  myie : Nat

def evaluate (x : Input) : Amount × Bool :=
  (repayment x.benefits.val (Amount.ofInt x.income) (Amount.ofInt x.myie),
   evalRuleEiBrCond rule_EIA_145_1
     { income := x.income, maxYearlyInsurableEarnings := x.myie })

/-- 1.25 times the maximum yearly insurable earnings. -/
def threshold (myie : Nat) : Amount :=
  amountMul ⟨125, 100⟩ (Amount.ofInt myie)

/-- Thirty per cent of the lesser of the benefits and the amount by which
    income exceeds the threshold. -/
def amountReference (x : Input) : Amount :=
  amountMul ⟨30, 100⟩
    (amountMin x.benefits.val (amountExcess (Amount.ofInt x.income) (threshold x.myie)))

/-- Income exceeds the threshold when it is not at or below it. -/
def exceedsThreshold (x : Input) : Bool :=
  !amountLe (Amount.ofInt x.income) (threshold x.myie)

def reference (x : Input) : Amount × Bool :=
  (amountReference x, exceedsThreshold x)

theorem amount_eq (x : Input) : (evaluate x).1 = amountReference x := by
  simp [evaluate, amountReference, threshold, repayment, ev, rule_EIA_145_1, evalExpr,
    lookupAmount]

theorem gate_eq (x : Input) : (evaluate x).2 = exceedsThreshold x := by
  simp only [evaluate, exceedsThreshold, threshold, evalRuleEiBrCond, rule_EIA_145_1,
    evalEiBrCond, amountLe, amountMul, Amount.ofInt]
  rw [Bool.eq_iff_iff]
  simp only [decide_eq_true_eq, Bool.not_eq_true', decide_eq_false_iff_not]
  omega

theorem correct (x : Input) : evaluate x = reference x :=
  Prod.ext (amount_eq x) (gate_eq x)

/-- At or below the threshold, the excess of income over it is nil. -/
theorem excess_nil (x : Input) (h : exceedsThreshold x = false) :
    (amountExcess (Amount.ofInt x.income) (threshold x.myie)).num = 0 := by
  simp only [exceedsThreshold, threshold, amountLe, amountMul, Amount.ofInt,
    Bool.not_eq_false', decide_eq_true_eq] at h
  simp only [amountExcess, amountMax, threshold, amountLe, amountSub, amountMul, Amount.ofInt]
  split
  · rename_i hle
    simp only [decide_eq_true_eq] at hle
    dsimp only
    omega
  · rfl

example : amountEq (evaluate ⟨⟨⟨10000, 1⟩, by decide⟩, 100000, 60000⟩).1 ⟨3000, 1⟩ = true := by decide
example : amountEq (evaluate ⟨⟨⟨10000, 1⟩, by decide⟩, 80000, 60000⟩).1 ⟨1500, 1⟩ = true := by decide
example : (evaluate ⟨⟨⟨10000, 1⟩, by decide⟩, 75000, 60000⟩).2 = false := by decide
example : (evaluate ⟨⟨⟨10000, 1⟩, by decide⟩, 75001, 60000⟩).2 = true := by decide

end Repayment

/-! ## Section 145(2): the exception for a claimant with under one week -/

namespace Exception

/-- Less than one whole week of regular benefits is no week. -/
def reference (caseFacts : EiBrCase) : Prop :=
  caseFacts.prior10YrRegularBenefitWeeks = 0

theorem correct (caseFacts : EiBrCase) :
    reference caseFacts ↔ evalRuleEiBrCond rule_EIA_145_2 caseFacts = true := by
  simp only [reference, evalRuleEiBrCond, rule_EIA_145_2, evalEiBrCond, decide_eq_true_eq]
  omega

example : evalRuleEiBrCond rule_EIA_145_2 { prior10YrRegularBenefitWeeks := 0 } = true := by decide
example : evalRuleEiBrCond rule_EIA_145_2 { prior10YrRegularBenefitWeeks := 1 } = false := by decide

end Exception

/-! ## Section 145(3): weeks beginning before June 30, 1996 -/

namespace ExcludedWeeks

def reference (caseFacts : EiBrCase) : Prop :=
  caseFacts.facts.contains .regularBenefitsBeforeJune30_1996 = true

theorem correct (caseFacts : EiBrCase) :
    reference caseFacts ↔ evalRuleEiBrCond rule_EIA_145_3 caseFacts = true := by
  simp [reference, evalRuleEiBrCond, rule_EIA_145_3, evalEiBrCond]

end ExcludedWeeks

/-! ## Section 145(4): time for repayment -/

namespace RepaymentAfterDeath

/-- The number of months after the day of death within which the repayment
    must be made, when paragraph (a) applies. -/
def monthsAfterDeath (caseFacts : EiBrCase) : Option Amount :=
  monthsWhenApplies rule_EIA_145_4_A caseFacts

def reference (caseFacts : EiBrCase) : Option Amount :=
  if caseFacts.facts.contains .diedAfterOctBeforeMayNextYear then some ⟨6, 1⟩ else none

theorem monthsAfterDeath_eq_reference (caseFacts : EiBrCase) :
    monthsAfterDeath caseFacts = reference caseFacts := by
  simp [monthsAfterDeath, monthsWhenApplies, reference, evalRuleEiBrCond, rule_EIA_145_4_A,
    evalEiBrCond]

def outcomeMatches (q : EiBrCase × Option Amount) : Prop :=
  monthsAfterDeath q.1 = q.2

theorem outcomeMatches_iff (q : EiBrCase × Option Amount) :
    reference q.1 = q.2 ↔ outcomeMatches q := by
  simp [outcomeMatches, monthsAfterDeath_eq_reference]

example : monthsAfterDeath { facts := [.diedAfterOctBeforeMayNextYear] } = some ⟨6, 1⟩ := by decide
example : monthsAfterDeath {} = none := by decide

end RepaymentAfterDeath

namespace RepaymentOtherCase

/-- Paragraph (b) covers every case outside paragraph (a). -/
def reference (caseFacts : EiBrCase) : Prop :=
  caseFacts.facts.contains .diedAfterOctBeforeMayNextYear = false

theorem correct (caseFacts : EiBrCase) :
    reference caseFacts ↔ evalRuleEiBrCond rule_EIA_145_4_B caseFacts = true := by
  simp [reference, evalRuleEiBrCond, rule_EIA_145_4_B, evalEiBrCond]

end RepaymentOtherCase

/-! ## Section 145(5): repayments leave the count of weeks unchanged -/

namespace Limitation

/-- `weeksPaid` counts weeks of regular benefits paid in the ten years, after
    section 145(3). `weeksRepaid` counts those later repaid under section 145. -/
structure Input where
  weeksPaid : Nat
  weeksRepaid : Nat

/-- The weeks counted for subsection (2). Without the record's edge to that
    subsection, a repaid week would come off the count. -/
def countedWeeks (x : Input) : Nat :=
  if edgeExists rules "EIA-145-5" "145(2)" .forGreaterCertainty then x.weeksPaid
  else x.weeksPaid - x.weeksRepaid

/-- Whether the subsection (2) exception applies on the counted weeks. -/
def exceptionApplies (x : Input) : Bool :=
  evalRuleEiBrCond rule_EIA_145_2 { prior10YrRegularBenefitWeeks := countedWeeks x }

/-- The exception turns on the weeks paid alone. -/
def reference (x : Input) : Prop :=
  x.weeksPaid = 0

theorem correct (x : Input) : reference x ↔ exceptionApplies x = true := by
  simp only [reference, exceptionApplies, countedWeeks, combo_edge_2, if_true,
    evalRuleEiBrCond, rule_EIA_145_2, evalEiBrCond, decide_eq_true_eq]
  omega

/-- Repaying every week paid does not bring the exception back. -/
theorem repaid_week_still_counts (weeks : Nat) (h : 0 < weeks) :
    exceptionApplies ⟨weeks, weeks⟩ = false := by
  cases hx : exceptionApplies ⟨weeks, weeks⟩
  · rfl
  · have := (correct ⟨weeks, weeks⟩).mpr hx
    simp only [reference] at this
    omega

example : exceptionApplies ⟨0, 0⟩ = true := by decide
example : exceptionApplies ⟨3, 3⟩ = false := by decide

end Limitation

/-! ## Section 144, benefit repayment: the amount determined under section 145 -/

namespace Determination

structure Input where
  benefits : ExactAmount
  income : Int
  myie : Nat
  priorWeeks : Nat

def Input.case (x : Input) : EiBrCase :=
  { income := x.income, maxYearlyInsurableEarnings := x.myie,
    prior10YrRegularBenefitWeeks := x.priorWeeks }

def Input.amounts (x : Input) : Repayment.Input :=
  ⟨x.benefits, x.income, x.myie⟩

/-- The benefit repayment for the year, if any. Subsection 145(1) applies on
    its own condition unless the record of subsection 145(2) excepts the
    claimant. -/
def benefitRepayment (x : Input) : Option Amount :=
  match rule_EIA_144_BR.kind with
  | .definition =>
    if evalRuleEiBrCond rule_EIA_145_1 x.case &&
        !(edgeExists rules "EIA-145-2" "145(1)" .exception &&
          evalRuleEiBrCond rule_EIA_145_2 x.case) then
      some (repayment x.benefits.val (Amount.ofInt x.income) (Amount.ofInt x.myie))
    else none
  | _ => none

/-- An amount is determined when income exceeds the threshold and the claimant
    was paid at least one week of regular benefits in the ten years before. -/
def reference (x : Input) : Option Amount :=
  if Repayment.exceedsThreshold x.amounts = true ∧ 1 ≤ x.priorWeeks then
    some (Repayment.amountReference x.amounts)
  else none

theorem correct (x : Input) : benefitRepayment x = reference x := by
  have hgate : evalRuleEiBrCond rule_EIA_145_1 x.case =
      Repayment.exceedsThreshold x.amounts := by
    simpa [evalRuleEiBrCond, rule_EIA_145_1, evalEiBrCond, Input.case, Input.amounts,
      Repayment.evaluate] using Repayment.gate_eq x.amounts
  have hamount : repayment x.benefits.val (Amount.ofInt x.income) (Amount.ofInt x.myie) =
      Repayment.amountReference x.amounts := Repayment.amount_eq x.amounts
  have hexc : evalRuleEiBrCond rule_EIA_145_2 x.case = decide (x.priorWeeks < 1) := by
    simp [evalRuleEiBrCond, rule_EIA_145_2, evalEiBrCond, Input.case]
  have hkind : rule_EIA_144_BR.kind = .definition := rfl
  simp only [benefitRepayment, hkind, reference, combo_edge_1, Bool.true_and, hexc, hgate,
    hamount]
  by_cases hg : Repayment.exceedsThreshold x.amounts = true <;>
    by_cases hw : x.priorWeeks < 1 <;> simp [hg, hw] <;> omega

example : (benefitRepayment ⟨⟨⟨10000, 1⟩, by decide⟩, 100000, 60000, 4⟩).isSome = true := by decide
example : benefitRepayment ⟨⟨⟨10000, 1⟩, by decide⟩, 100000, 60000, 0⟩ = none := by decide
example : benefitRepayment ⟨⟨⟨10000, 1⟩, by decide⟩, 75000, 60000, 4⟩ = none := by decide

end Determination

/-! ## Section 146: who files the return, and when -/

namespace ReturnAfterDeath

/-- Paragraph (a): a repayment is required and the claimant died in the
    stated period. -/
def applies (caseFacts : EiBrCase) : Prop :=
  caseFacts.facts.contains .requiredToMakeBenefitRepayment = true ∧
  caseFacts.facts.contains .diedAfterOctBeforeMayNextYear = true

theorem applies_iff (caseFacts : EiBrCase) :
    applies caseFacts ↔ evalRuleEiBrCond rule_EIA_146_A caseFacts = true := by
  simp [applies, evalRuleEiBrCond, rule_EIA_146_A, evalEiBrCond]

/-- The number of months after the day of death within which the legal
    representative must file. -/
def monthsAfterDeath (caseFacts : EiBrCase) : Option Amount :=
  monthsWhenApplies rule_EIA_146_A caseFacts

def reference (caseFacts : EiBrCase) : Option Amount :=
  if caseFacts.facts.contains .requiredToMakeBenefitRepayment &&
      caseFacts.facts.contains .diedAfterOctBeforeMayNextYear then some ⟨6, 1⟩
  else none

theorem monthsAfterDeath_eq_reference (caseFacts : EiBrCase) :
    monthsAfterDeath caseFacts = reference caseFacts := by
  simp [monthsAfterDeath, monthsWhenApplies, reference, evalRuleEiBrCond, rule_EIA_146_A,
    evalEiBrCond]

def outcomeMatches (q : EiBrCase × Option Amount) : Prop :=
  monthsAfterDeath q.1 = q.2

theorem outcomeMatches_iff (q : EiBrCase × Option Amount) :
    reference q.1 = q.2 ↔ outcomeMatches q := by
  simp [outcomeMatches, monthsAfterDeath_eq_reference]

example : monthsAfterDeath
    { facts := [.requiredToMakeBenefitRepayment, .diedAfterOctBeforeMayNextYear] } =
    some ⟨6, 1⟩ := by decide
example : monthsAfterDeath { facts := [.diedAfterOctBeforeMayNextYear] } = none := by decide

end ReturnAfterDeath

namespace ReturnOtherClaimant

/-- Paragraph (b): a repayment is required, paragraph (a) does not apply, and
    a representative files only where the claimant is unable to. -/
def reference (caseFacts : EiBrCase) : Prop :=
  caseFacts.facts.contains .requiredToMakeBenefitRepayment = true ∧
  caseFacts.facts.contains .diedAfterOctBeforeMayNextYear = false ∧
  (caseFacts.facts.contains .filerIsAlternativeLegalRep = true →
    caseFacts.facts.contains .claimantUnableToFile = true)

theorem correct (caseFacts : EiBrCase) :
    reference caseFacts ↔ evalRuleEiBrCond rule_EIA_146_B caseFacts = true := by
  simp only [reference, evalRuleEiBrCond, rule_EIA_146_B, evalEiBrCond]
  cases caseFacts.facts.contains .requiredToMakeBenefitRepayment <;>
    cases caseFacts.facts.contains .diedAfterOctBeforeMayNextYear <;>
    cases caseFacts.facts.contains .filerIsAlternativeLegalRep <;>
    cases caseFacts.facts.contains .claimantUnableToFile <;> simp

end ReturnOtherClaimant

namespace ReturnOnNotice

/-- Paragraph (c): a repayment is required, no return was filed by the
    claimant or their legal representative, and the Minister required the
    person by written notice to file. -/
def reference (caseFacts : EiBrCase) : Prop :=
  caseFacts.facts.contains .requiredToMakeBenefitRepayment = true ∧
  caseFacts.facts.contains .claimantOrRepFiledReturn = false ∧
  caseFacts.facts.contains .ministerRequiredByWrittenNotice = true

theorem correct (caseFacts : EiBrCase) :
    reference caseFacts ↔ evalRuleEiBrCond rule_EIA_146_C caseFacts = true := by
  simp [reference, evalRuleEiBrCond, rule_EIA_146_C, evalEiBrCond]

end ReturnOnNotice

/-! ## Section 147: the estimate in the return -/

namespace Estimate

/-- A person is required by section 146 to file when one of its three
    paragraphs requires it. -/
def reference (caseFacts : EiBrCase) : Prop :=
  ReturnAfterDeath.applies caseFacts ∨ ReturnOtherClaimant.reference caseFacts ∨
    ReturnOnNotice.reference caseFacts

theorem correct (caseFacts : EiBrCase) :
    reference caseFacts ↔ evalRuleEiBrCond rule_EIA_147 caseFacts = true := by
  rw [s146_iff_s147]
  simp only [reference, Bool.or_eq_true, ← ReturnAfterDeath.applies_iff,
    ← ReturnOtherClaimant.correct, ← ReturnOnNotice.correct, or_assoc]

end Estimate

/-! ## Section 149: wording of the applied Income Tax Act provisions -/

namespace IncomeTaxWording

/-- Expressions in the applied Income Tax Act provisions. -/
inductive Term where
  | act
  | person
  | taxpayer
  | tax
  | taxes
  | underThisPart
  | paragraph163_2_a
  | other
  deriving DecidableEq

inductive Reading where
  | partVII
  | claimant
  | benefitRepayment
  | underPartVII
  | repaymentPayableUnder145
  | noStatedSubstitution
  deriving DecidableEq

/-- The typed substitution for one deeming edge, keyed by its quoted words. -/
def substitution (words : String) (term : Term) : Option Reading :=
  if words = "“Act” shall be read as “Part VII of the Employment Insurance Act ”" then
    if term = .act then some .partVII else none
  else if words = "“person” and “taxpayer” shall be read as “claimant”" then
    if term = .person ∨ term = .taxpayer then some .claimant else none
  else if words = "“tax” and “taxes” shall be read as “benefit repayment”" then
    if term = .tax ∨ term = .taxes then some .benefitRepayment else none
  else if words = "“under this Part” shall be read as “under Part VII of the Employment Insurance Act ”" then
    if term = .underThisPart then some .underPartVII else none
  else if words = "paragraph 163(2)(a) of the Income Tax Act shall be read as follows" then
    if term = .paragraph163_2_a then some .repaymentPayableUnder145 else none
  else none

/-- Read a term through the record's deeming edges, in order. -/
def readAs (term : Term) : Reading :=
  match rule_EIA_149.kind with
  | .definition =>
    (rule_EIA_149.overrides.findSome? fun edge =>
      if edge.kind = .deeming then substitution edge.words term else none).getD
      .noStatedSubstitution
  | _ => .noStatedSubstitution

/-- Paragraphs (a) to (e) of section 149. -/
def reference : Term → Reading
  | .act => .partVII
  | .person => .claimant
  | .taxpayer => .claimant
  | .tax => .benefitRepayment
  | .taxes => .benefitRepayment
  | .underThisPart => .underPartVII
  | .paragraph163_2_a => .repaymentPayableUnder145
  | .other => .noStatedSubstitution

theorem readAs_eq_reference (term : Term) : readAs term = reference term := by
  cases term <;> decide

/-- Every deeming edge of the record has a typed substitution. -/
theorem every_edge_read :
    (rule_EIA_149.overrides.all fun edge =>
      decide (edge.kind = .deeming) &&
        [Term.act, .person, .taxpayer, .tax, .taxes, .underThisPart, .paragraph163_2_a].any
          fun term => (substitution edge.words term).isSome) = true := by
  decide

def readingMatches (q : Term × Reading) : Prop :=
  readAs q.1 = q.2

theorem readingMatches_iff (q : Term × Reading) :
    reference q.1 = q.2 ↔ readingMatches q := by
  simp [readingMatches, readAs_eq_reference]

end IncomeTaxWording

/-! ## Section 151: communication of information -/

namespace Communication

def reference (caseFacts : EiBrCase) : Prop :=
  caseFacts.facts.contains .obtainedUnderITA = true ∧
  caseFacts.facts.contains .necessaryForPartVIIAndS43 = true ∧
  caseFacts.facts.contains .recipientIsCommissionOrAuthorized = true

theorem correct (caseFacts : EiBrCase) :
    reference caseFacts ↔ evalRuleEiBrCond rule_EIA_151_1 caseFacts = true := by
  simp [reference, evalRuleEiBrCond, rule_EIA_151_1, evalEiBrCond]

end Communication

namespace AuthorizedPerson

def reference (caseFacts : EiBrCase) : Prop :=
  caseFacts.facts.contains .obtainedUnderS151_1 = true ∧
  caseFacts.facts.contains .personAuthorizedByCommission = true

theorem correct (caseFacts : EiBrCase) :
    reference caseFacts ↔ evalRuleEiBrCond rule_EIA_151_2 caseFacts = true := by
  simp [reference, evalRuleEiBrCond, rule_EIA_151_2, evalEiBrCond]

end AuthorizedPerson

/-! ## Section 152: regulations -/

namespace Regulations

def reference (caseFacts : EiBrCase) : Prop :=
  caseFacts.facts.contains .governorInCouncilApprovesRegulations = true

theorem correct (caseFacts : EiBrCase) :
    reference caseFacts ↔ evalRuleEiBrCond rule_EIA_152 caseFacts = true := by
  simp [reference, evalRuleEiBrCond, rule_EIA_152, evalEiBrCond]

end Regulations

end CaLaw.Semantics.EiBenefitRepayment
