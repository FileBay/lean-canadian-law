import CaLaw.Rules.CanadaWorkersBenefit
import CaLaw.Rules.Properties

/-!
# CaLaw.Rules.CanadaWorkersBenefitProperties: the Workers
Benefit properties, proved over the full input range

Stage 1's combination findings (results/stage1-cwb-summary.json)
were measured on a grid of 48,841 points. This file restates
them as properties of the encoded formulas, proved for every
input (amounts with positive denominators: genuine
quantities), using the property layer in
CaLaw.Rules.Properties. What is proved here replaces the grid
as the evidence of record for those claims. The one claim
that does not fully lift is named at the end of this file,
with the exact lemma it waits on; for that claim the grid
result stands, labelled as grid evidence.

The four findings, and their status here:

1. The base and supplement phase-outs abut exactly at
   adjusted net income 32,244 (single) and 42,197 (family),
   with maximal combined clawback 15 percent. The abutment
   itself is proved (abuts_single, abuts_family, with the
   meeting-point identities), and the no-stacking half of
   the rate claim is proved (phaseouts_never_stack: at every
   income, at least one of the two phase-out terms is zero
   or the base is already exhausted). The rate bound as a
   Lipschitz statement over arbitrary income pairs is NOT
   proved; see the note at the end of this file.
2. A supplement-only band exists, single: adjusted net
   income 32,244 to 37,044. Proved (band_single), with the
   top endpoint closed by decide (supp_zero_at_37044).
3. The secondary earner exemption (s. 122.7(1.3)) moves
   outcomes only upward. Proved (exemption_upward).
4. Advance payments (s. 122.72) and entitlement
   (ss. 122.7) are never netted against each other in
   ss. 122.7 to 122.72. Proved at the level of the encoding
   (nonetting): the entitlement formulas mention only the
   four income variables, the advance formula mentions only
   the preceding year's total, and no entitlement formula
   mentions that variable, so no encoded formula subtracts
   one from the other.

Exclusivity is the one property kind the regime does not
instantiate: the base and the supplement pay on the same
inputs by design (they stack, golden_5_total: 1,395 + 720 =
2,115). cwb_not_exclusive proves the non-instantiation from
the slice's own golden cases, so the absence is a checked
fact, not an oversight.
-/

namespace CaLaw.Rules

/-- Positivity of a literal amount's denominator. -/
theorem pos_lit {n : Int} {d : Nat} (hd : 0 < d) :
    Pos (⟨n, d⟩ : Amount) := hd

/-- A literal amount with a nonnegative numerator is
    nonnegative in the order. -/
theorem ale_zero_lit {n : Int} {d : Nat} (hn : 0 ≤ n) :
    ale (Amount.ofInt 0) (⟨n, d⟩ : Amount) := by
  show (0 : Int) * (d : Int) ≤ n * (1 : Int)
  simpa using hn

/-- Positivity of a whole-number amount. -/
theorem pos_ofInt (n : Int) : Pos (Amount.ofInt n) := Nat.one_pos

theorem r27_nonneg : ale (Amount.ofInt 0) (⟨27, 100⟩ : Amount) :=
  ale_zero_lit (by omega)

theorem r15_nonneg : ale (Amount.ofInt 0) (⟨15, 100⟩ : Amount) :=
  ale_zero_lit (by omega)

theorem r75_nonneg : ale (Amount.ofInt 0) (⟨75, 1000⟩ : Amount) :=
  ale_zero_lit (by omega)

theorem r16_nonneg : ale (Amount.ofInt 0) (⟨1, 6⟩ : Amount) :=
  ale_zero_lit (by omega)

/-- Multiplication by zero is zero, as amount equality. -/
theorem mul_zero_amountEq {r : Amount} :
    amountEq (amountMul r (Amount.ofInt 0)) (Amount.ofInt 0) = true := by
  rw [amountEq_iff]
  have hcast : ((1 : Nat) : Int) = 1 := rfl
  simp only [amountMul, natCast_mul', Amount.ofInt, hcast,
    Int.mul_zero, Int.zero_mul, Int.mul_one]

/-- A phase-out term whose threshold has not been reached is
    zero-valued: both directions of the order against zero.
    `x` is the income the phase-out runs over, `T` its
    threshold, `r` its (nonnegative) rate. -/
theorem phaseout_term_zero {r T x : Amount}
    (hr : ale (Amount.ofInt 0) r) (hrP : Pos r) (h : ale x T) :
    ale (amountMul r (amountExcess x T)) (Amount.ofInt 0) ∧
    ale (Amount.ofInt 0) (amountMul r (amountExcess x T)) := by
  have heq := ale_of_amountEq (excess_eq_zero h)
  constructor
  · exact ale_trans (pos_mul hrP (pos_ofInt 0))
      (mul_mono_right hr heq.1)
      (ale_of_amountEq mul_zero_amountEq).1
  · exact mul_nonneg hr excess_nonneg

/-- A component whose phase-out term is zero-valued stands
    at its full (un-phased-out) value: both directions of the
    order against that value. -/
theorem full_of_phaseout_zero {A B : Amount}
    (hA0 : ale (Amount.ofInt 0) A) (hAP : Pos A) (hBP : Pos B)
    (hB1 : ale B (Amount.ofInt 0)) (hB2 : ale (Amount.ofInt 0) B) :
    ale (amountExcess A B) A ∧ ale A (amountExcess A B) :=
  ⟨excess_le_left hA0 hB2,
   ale_trans (pos_sub hAP hBP) (sub_ge_left_of_nonpos hB1)
     (sub_le_excess (sub_nonneg_of_le
       (ale_trans (show Pos (Amount.ofInt 0) from Nat.one_pos)
         hB1 hA0)))⟩

/-! ## The encoded formulas, as amount algebra

Each evaluation function of the slice, unfolded once. The
proofs are `rfl`: evaluation of the encoded expression is
the amount expression on the right, by the definitions. -/

theorem benefit2Single_eq (wi ani : Amount) :
    benefit2Single wi ani =
      amountExcess
        (amountMin ⟨1395, 1⟩
          (amountMul ⟨27, 100⟩ (amountExcess wi ⟨3000, 1⟩)))
        (amountMul ⟨15, 100⟩ (amountExcess ani ⟨22944, 1⟩)) := rfl

theorem benefit2Family_eq (wi wiS ani aniS : Amount) :
    benefit2Family wi wiS ani aniS =
      amountExcess
        (amountMin ⟨2403, 1⟩
          (amountMul ⟨27, 100⟩
            (amountExcess (amountAdd wi wiS) ⟨3000, 1⟩)))
        (amountMul ⟨15, 100⟩
          (amountExcess (amountAdd ani aniS) ⟨26177, 1⟩)) := rfl

theorem supp3Single_eq (wi ani : Amount) :
    supp3Single wi ani =
      amountExcess
        (amountMin ⟨720, 1⟩
          (amountMul ⟨27, 100⟩ (amountExcess wi ⟨1150, 1⟩)))
        (amountMul ⟨15, 100⟩ (amountExcess ani ⟨32244, 1⟩)) := rfl

theorem supp3Family_eq (wi wiS ani aniS : Amount) :
    supp3Family wi wiS ani aniS =
      amountExcess
        (amountMin ⟨720, 1⟩
          (amountMul ⟨27, 100⟩ (amountExcess wi ⟨1150, 1⟩)))
        (amountMul ⟨15, 100⟩
          (amountExcess (amountAdd ani aniS) ⟨42197, 1⟩)) := rfl

theorem supp3SpouseDTC_eq (wi wiS ani aniS : Amount) :
    supp3SpouseDTC wi wiS ani aniS =
      amountExcess
        (amountMin ⟨720, 1⟩
          (amountMul ⟨27, 100⟩ (amountExcess wi ⟨1150, 1⟩)))
        (amountMul ⟨75, 1000⟩
          (amountExcess (amountAdd ani aniS) ⟨42197, 1⟩)) := rfl

theorem deemedAniSpouse_eq (aniS wiS : Amount) :
    deemedAniSpouse aniS wiS =
      amountExcess aniS (amountMin wiS ⟨14000, 1⟩) := rfl

theorem advanceMonthly_eq (prev : Amount) :
    advanceMonthly prev = amountMul ⟨1, 6⟩ prev := rfl

/-! ## Floor: no computed amount is negative -/

theorem floor_benefit2Single (wi : Amount) :
    Floor (benefit2Single wi) := fun ani => by
  rw [benefit2Single_eq]
  exact excess_nonneg

theorem floor_benefit2Family (wi wiS ani : Amount) :
    Floor (fun aniS => benefit2Family wi wiS ani aniS) :=
  fun aniS => by
    dsimp only
    rw [benefit2Family_eq]
    exact excess_nonneg

theorem floor_supp3Single (wi : Amount) :
    Floor (supp3Single wi) := fun ani => by
  rw [supp3Single_eq]
  exact excess_nonneg

theorem floor_supp3Family (wi wiS ani : Amount) :
    Floor (fun aniS => supp3Family wi wiS ani aniS) :=
  fun aniS => by
    dsimp only
    rw [supp3Family_eq]
    exact excess_nonneg

theorem floor_supp3SpouseDTC (wi wiS ani : Amount) :
    Floor (fun aniS => supp3SpouseDTC wi wiS ani aniS) :=
  fun aniS => by
    dsimp only
    rw [supp3SpouseDTC_eq]
    exact excess_nonneg

theorem floor_deemedAniSpouse (wiS : Amount) :
    Floor (fun aniS => deemedAniSpouse aniS wiS) :=
  fun aniS => by
    dsimp only
    rw [deemedAniSpouse_eq]
    exact excess_nonneg

/-- The s. 122.7(1.3)(a) deemed income is floored as well.
    Stated on the evaluation directly (the slice has no
    named evaluation function for this branch); the formula
    is excess-topped, so the floor is the excess floor. -/
theorem floor_1_3a (wi ani : Amount) :
    ale (Amount.ofInt 0)
      (evalExpr (env4 wi (d 0) ani (d 0))
        (ruleFormula rule_CWB_122_7_1_3a)) :=
  excess_nonneg

/-- The advance is a sixth of a preceding-year total; it is
    nonnegative whenever that total is (and the preceding
    year's total is a sum of floored amounts, by the floors
    above). -/
theorem floor_advance (prev : Amount)
    (h : ale (Amount.ofInt 0) prev) :
    ale (Amount.ofInt 0) (advanceMonthly prev) := by
  rw [advanceMonthly_eq]
  exact mul_nonneg r16_nonneg h

/-! ## Monotonicity

Phase-ins rise with working income; phase-outs fall with
adjusted net income. Each statement is the property kind
applied to one varying input, the fixed inputs carrying
their positivity with them. -/

theorem benefit2Single_antitone_ani (wi : Amount) (hwi : Pos wi) :
    Antitone (benefit2Single wi) :=
  fun ani1 ani2 ha1 ha2 h => by
    rw [benefit2Single_eq, benefit2Single_eq]
    exact excess_anti_right
      (pos_min (pos_lit Nat.one_pos)
        (pos_mul (pos_lit (by omega)) (pos_excess hwi (pos_lit Nat.one_pos))))
      (pos_mul (pos_lit (by omega)) (pos_excess ha1 (pos_lit Nat.one_pos)))
      (mul_mono_right r15_nonneg
        (excess_mono_left ha2 (pos_lit Nat.one_pos) h))

theorem benefit2Single_monotone_wi (ani : Amount) (hani : Pos ani) :
    Monotone (fun wi => benefit2Single wi ani) :=
  fun wi1 wi2 hw1 hw2 h => by
    dsimp only
    rw [benefit2Single_eq, benefit2Single_eq]
    exact excess_mono_left
      (pos_min (pos_lit Nat.one_pos)
        (pos_mul (pos_lit (by omega)) (pos_excess hw2 (pos_lit Nat.one_pos))))
      (pos_mul (pos_lit (by omega)) (pos_excess hani (pos_lit Nat.one_pos)))
      (min_mono_right
        (pos_mul (pos_lit (by omega)) (pos_excess hw1 (pos_lit Nat.one_pos)))
        (mul_mono_right r27_nonneg
          (excess_mono_left hw2 (pos_lit Nat.one_pos) h)))

theorem benefit2Family_antitone_ani (wi wiS aniS : Amount)
    (hwi : Pos wi) (hwiS : Pos wiS) (haniS : Pos aniS) :
    Antitone (fun ani => benefit2Family wi wiS ani aniS) :=
  fun ani1 ani2 ha1 ha2 h => by
    dsimp only
    rw [benefit2Family_eq, benefit2Family_eq]
    exact excess_anti_right
      (pos_min (pos_lit Nat.one_pos)
        (pos_mul (pos_lit (by omega))
          (pos_excess (pos_add hwi hwiS) (pos_lit Nat.one_pos))))
      (pos_mul (pos_lit (by omega))
        (pos_excess (pos_add ha1 haniS) (pos_lit Nat.one_pos)))
      (mul_mono_right r15_nonneg
        (excess_mono_left (pos_add ha2 haniS) (pos_lit Nat.one_pos)
          (add_mono_left h)))

theorem benefit2Family_antitone_aniS (wi wiS ani : Amount)
    (hwi : Pos wi) (hwiS : Pos wiS) (hani : Pos ani) :
    Antitone (fun aniS => benefit2Family wi wiS ani aniS) :=
  fun aniS1 aniS2 ha1 ha2 h => by
    dsimp only
    rw [benefit2Family_eq, benefit2Family_eq]
    exact excess_anti_right
      (pos_min (pos_lit Nat.one_pos)
        (pos_mul (pos_lit (by omega))
          (pos_excess (pos_add hwi hwiS) (pos_lit Nat.one_pos))))
      (pos_mul (pos_lit (by omega))
        (pos_excess (pos_add hani ha1) (pos_lit Nat.one_pos)))
      (mul_mono_right r15_nonneg
        (excess_mono_left (pos_add hani ha2) (pos_lit Nat.one_pos)
          (add_mono_right h)))

theorem supp3Single_antitone_ani (wi : Amount) (hwi : Pos wi) :
    Antitone (supp3Single wi) :=
  fun ani1 ani2 ha1 ha2 h => by
    rw [supp3Single_eq, supp3Single_eq]
    exact excess_anti_right
      (pos_min (pos_lit Nat.one_pos)
        (pos_mul (pos_lit (by omega)) (pos_excess hwi (pos_lit Nat.one_pos))))
      (pos_mul (pos_lit (by omega)) (pos_excess ha1 (pos_lit Nat.one_pos)))
      (mul_mono_right r15_nonneg
        (excess_mono_left ha2 (pos_lit Nat.one_pos) h))

theorem supp3Family_antitone_aniS (wi wiS ani : Amount)
    (hwi : Pos wi) (hani : Pos ani) :
    Antitone (fun aniS => supp3Family wi wiS ani aniS) :=
  fun aniS1 aniS2 ha1 ha2 h => by
    dsimp only
    rw [supp3Family_eq, supp3Family_eq]
    exact excess_anti_right
      (pos_min (pos_lit Nat.one_pos)
        (pos_mul (pos_lit (by omega)) (pos_excess hwi (pos_lit Nat.one_pos))))
      (pos_mul (pos_lit (by omega))
        (pos_excess (pos_add hani ha1) (pos_lit Nat.one_pos)))
      (mul_mono_right r15_nonneg
        (excess_mono_left (pos_add hani ha2) (pos_lit Nat.one_pos)
          (add_mono_right h)))

theorem supp3SpouseDTC_antitone_aniS (wi wiS ani : Amount)
    (hwi : Pos wi) (hani : Pos ani) :
    Antitone (fun aniS => supp3SpouseDTC wi wiS ani aniS) :=
  fun aniS1 aniS2 ha1 ha2 h => by
    dsimp only
    rw [supp3SpouseDTC_eq, supp3SpouseDTC_eq]
    exact excess_anti_right
      (pos_min (pos_lit Nat.one_pos)
        (pos_mul (pos_lit (by omega)) (pos_excess hwi (pos_lit Nat.one_pos))))
      (pos_mul (pos_lit (by omega))
        (pos_excess (pos_add hani ha1) (pos_lit Nat.one_pos)))
      (mul_mono_right r75_nonneg
        (excess_mono_left (pos_add hani ha2) (pos_lit Nat.one_pos)
          (add_mono_right h)))

theorem deemedAniSpouse_monotone_aniS (wiS : Amount)
    (hwiS : Pos wiS) :
    Monotone (fun aniS => deemedAniSpouse aniS wiS) :=
  fun aniS1 aniS2 ha1 ha2 h => by
    dsimp only
    rw [deemedAniSpouse_eq, deemedAniSpouse_eq]
    exact excess_mono_left ha2
      (pos_min hwiS (pos_lit Nat.one_pos)) h

theorem deemedAniSpouse_antitone_wiS (aniS : Amount)
    (haniS : Pos aniS) :
    Antitone (fun wiS => deemedAniSpouse aniS wiS) :=
  fun wiS1 wiS2 hw1 hw2 h => by
    dsimp only
    rw [deemedAniSpouse_eq, deemedAniSpouse_eq]
    exact excess_anti_right haniS
      (pos_min hw1 (pos_lit Nat.one_pos))
      (min_mono_left hw1 h)

theorem advanceMonthly_monotone :
    Monotone advanceMonthly :=
  fun prev1 prev2 _ _ h => by
    rw [advanceMonthly_eq, advanceMonthly_eq]
    exact mul_mono_right r16_nonneg h

/-! ## Abutment

The phase-out of the base (15 percent over 22,944, cap
1,395) has consumed the whole cap exactly when adjusted net
income reaches 22,944 + 1,395 / 0.15 = 32,244, which is
where the supplement's phase-out starts. The family numbers
are 26,177 + 2,403 / 0.15 = 42,197. -/

/-- The meeting point, single: 22,944 + 9,300 = 32,244,
    where 9,300 = 1,395 / (15/100). -/
theorem abut_identity_single :
    amountEq (amountAdd ⟨22944, 1⟩ ⟨9300, 1⟩) ⟨32244, 1⟩ = true := by
  decide

/-- The meeting point, family: 26,177 + 16,020 = 42,197,
    where 16,020 = 2,403 / (15/100). -/
theorem abut_identity_family :
    amountEq (amountAdd ⟨26177, 1⟩ ⟨16020, 1⟩) ⟨42197, 1⟩ = true := by
  decide

/-- At and past 32,244 the single base benefit is zero, at
    every working income: the phase-out term there is at
    least the 1,395 cap. -/
theorem base_zero_of_ge_32244 (wi ani : Amount) (hani : Pos ani)
    (h : ale (⟨32244, 1⟩ : Amount) ani) :
    amountEq (benefit2Single wi ani) (Amount.ofInt 0) = true := by
  rw [benefit2Single_eq]
  apply excess_eq_zero
  have hge := excess_ge_lit (t := 22944) (k := 9300) hani h
  have hmul := mul_mono_right r15_nonneg hge
  have heq := ale_of_amountEq
    (a := amountMul ⟨15, 100⟩ (⟨9300, 1⟩ : Amount)) (b := ⟨1395, 1⟩)
    (by decide)
  have hB : ale (⟨1395, 1⟩ : Amount)
      (amountMul ⟨15, 100⟩ (amountExcess ani ⟨22944, 1⟩)) :=
    ale_trans (pos_mul (pos_lit (by omega)) (pos_lit Nat.one_pos))
      heq.2 hmul
  exact ale_trans_lit 1395 min_le_left hB

/-- At and below 32,244 the single supplement stands at its
    full phase-in value: its phase-out term is zero-valued
    there. -/
theorem supp_full_of_le_32244 (wi ani : Amount)
    (hwi : Pos wi) (hani : Pos ani)
    (h : ale ani (⟨32244, 1⟩ : Amount)) :
    ale (supp3Single wi ani)
        (amountMin ⟨720, 1⟩
          (amountMul ⟨27, 100⟩ (amountExcess wi ⟨1150, 1⟩))) ∧
    ale (amountMin ⟨720, 1⟩
          (amountMul ⟨27, 100⟩ (amountExcess wi ⟨1150, 1⟩)))
        (supp3Single wi ani) := by
  rw [supp3Single_eq]
  have hB := phaseout_term_zero r15_nonneg (pos_lit (by omega)) h
  exact full_of_phaseout_zero
    (min_nonneg (ale_zero_lit (by omega))
      (mul_nonneg r27_nonneg excess_nonneg))
    (pos_min (pos_lit Nat.one_pos)
      (pos_mul (pos_lit (by omega)) (pos_excess hwi (pos_lit Nat.one_pos))))
    (pos_mul (pos_lit (by omega)) (pos_excess hani (pos_lit Nat.one_pos)))
    hB.1 hB.2

/-- Finding 1, single: the two phase-outs abut at 32,244. -/
theorem abuts_single :
    Abuts (benefit2Single (d 20000)) (supp3Single (d 20000))
      (fun _ => amountMin ⟨720, 1⟩
        (amountMul ⟨27, 100⟩ (amountExcess (d 20000) ⟨1150, 1⟩)))
      (⟨32244, 1⟩ : Amount) :=
  ⟨fun ani hani h => base_zero_of_ge_32244 (d 20000) ani hani h,
   fun ani hani h =>
     supp_full_of_le_32244 (d 20000) ani (pos_ofInt 20000) hani h⟩

/-- At and past a combined adjusted net income of 42,197
    the family base benefit is zero. Stated over the combined
    income `s` (the phase-out runs over the sum; here the sum
    is carried by one input, the other being zero). -/
theorem base_family_zero_of_ge_42197 (s : Amount) (hs : Pos s)
    (h : ale (⟨42197, 1⟩ : Amount) s) :
    amountEq (benefit2Family (d 40000) (d 40000) s (d 0))
      (Amount.ofInt 0) = true := by
  rw [benefit2Family_eq]
  apply excess_eq_zero
  have hge := excess_ge_lit (t := 26177) (k := 16020) hs h
  have htr : ale (amountExcess s ⟨26177, 1⟩)
      (amountExcess (amountAdd s (Amount.ofInt 0)) ⟨26177, 1⟩) :=
    (excess_add_zero hs (pos_lit Nat.one_pos)).2
  have hge2 : ale (Amount.ofInt 16020)
      (amountExcess (amountAdd s (Amount.ofInt 0)) ⟨26177, 1⟩) :=
    ale_trans (pos_excess hs (pos_lit Nat.one_pos)) hge htr
  have hmul := mul_mono_right r15_nonneg hge2
  have heq := ale_of_amountEq
    (a := amountMul ⟨15, 100⟩ (⟨16020, 1⟩ : Amount)) (b := ⟨2403, 1⟩)
    (by decide)
  have hB : ale (⟨2403, 1⟩ : Amount)
      (amountMul ⟨15, 100⟩
        (amountExcess (amountAdd s (d 0)) ⟨26177, 1⟩)) :=
    ale_trans (pos_mul (pos_lit (by omega)) (pos_lit Nat.one_pos))
      heq.2 hmul
  exact ale_trans_lit 2403 min_le_left hB

/-- At and below a combined 42,197 the family supplement
    (s. 122.7(3)(b) branch) stands at its full phase-in
    value. -/
theorem supp_family_full_of_le_42197 (s : Amount) (hs : Pos s)
    (h : ale s (⟨42197, 1⟩ : Amount)) :
    ale (supp3Family (d 20000) (d 0) s (d 0))
        (amountMin ⟨720, 1⟩
          (amountMul ⟨27, 100⟩ (amountExcess (d 20000) ⟨1150, 1⟩))) ∧
    ale (amountMin ⟨720, 1⟩
          (amountMul ⟨27, 100⟩ (amountExcess (d 20000) ⟨1150, 1⟩)))
        (supp3Family (d 20000) (d 0) s (d 0)) := by
  rw [supp3Family_eq]
  have hsum : ale (amountAdd s (Amount.ofInt 0)) (⟨42197, 1⟩ : Amount) :=
    ale_trans hs (ale_of_amountEq (add_zero_amountEq (a := s))).1 h
  have hB := phaseout_term_zero r15_nonneg (pos_lit (by omega)) hsum
  exact full_of_phaseout_zero
    (min_nonneg (ale_zero_lit (by omega))
      (mul_nonneg r27_nonneg excess_nonneg))
    (pos_min (pos_lit Nat.one_pos)
      (pos_mul (pos_lit (by omega))
        (pos_excess (pos_ofInt 20000) (pos_lit Nat.one_pos))))
    (pos_mul (pos_lit (by omega))
      (pos_excess (pos_add hs (pos_ofInt 0)) (pos_lit Nat.one_pos)))
    hB.1 hB.2

/-- Finding 1, family: the two phase-outs abut at a combined
    adjusted net income of 42,197. -/
theorem abuts_family :
    Abuts (fun s => benefit2Family (d 40000) (d 40000) s (d 0))
      (fun s => supp3Family (d 20000) (d 0) s (d 0))
      (fun _ => amountMin ⟨720, 1⟩
        (amountMul ⟨27, 100⟩ (amountExcess (d 20000) ⟨1150, 1⟩)))
      (⟨42197, 1⟩ : Amount) :=
  ⟨fun s hs h => base_family_zero_of_ge_42197 s hs h,
   fun s hs h => supp_family_full_of_le_42197 s hs h⟩

/-- The s. 122.7(3)(c) branch (spouse entitled under
    s. 118.3(1), the 7.5 percent phase-out) shares the
    42,197 threshold: at and below it, that supplement also
    stands at its full phase-in value. -/
theorem supp3c_full_of_le_42197 (wi wiS ani aniS : Amount)
    (hwi : Pos wi) (hani : Pos ani) (haniS : Pos aniS)
    (h : ale (amountAdd ani aniS) (⟨42197, 1⟩ : Amount)) :
    ale (supp3SpouseDTC wi wiS ani aniS)
        (amountMin ⟨720, 1⟩
          (amountMul ⟨27, 100⟩ (amountExcess wi ⟨1150, 1⟩))) ∧
    ale (amountMin ⟨720, 1⟩
          (amountMul ⟨27, 100⟩ (amountExcess wi ⟨1150, 1⟩)))
        (supp3SpouseDTC wi wiS ani aniS) := by
  rw [supp3SpouseDTC_eq]
  have hB := phaseout_term_zero r75_nonneg (pos_lit (by omega)) h
  exact full_of_phaseout_zero
    (min_nonneg (ale_zero_lit (by omega))
      (mul_nonneg r27_nonneg excess_nonneg))
    (pos_min (pos_lit Nat.one_pos)
      (pos_mul (pos_lit (by omega)) (pos_excess hwi (pos_lit Nat.one_pos))))
    (pos_mul (pos_lit (by omega))
      (pos_excess (pos_add hani haniS) (pos_lit Nat.one_pos)))
    hB.1 hB.2

/-- The no-stacking half of the rate claim, proved: at every
    adjusted net income, either the base is already zero, or
    the supplement's phase-out term is zero-valued (the
    supplement is not being clawed back). The two phase-outs
    are never active at once. -/
theorem phaseouts_never_stack (wi ani : Amount) (hani : Pos ani) :
    amountEq (benefit2Single wi ani) (Amount.ofInt 0) = true ∨
    (ale (amountMul ⟨15, 100⟩ (amountExcess ani ⟨32244, 1⟩))
        (Amount.ofInt 0) ∧
     ale (Amount.ofInt 0)
        (amountMul ⟨15, 100⟩ (amountExcess ani ⟨32244, 1⟩))) := by
  cases Int.le_total (32244 * (ani.den : Int)) (ani.num * (1 : Int)) with
  | inl hle =>
    left
    exact base_zero_of_ge_32244 wi ani hani hle
  | inr hge =>
    right
    exact phaseout_term_zero r15_nonneg (pos_lit (by omega)) hge

/-! ## The supplement-only band (finding 2) -/

/-- The supplement's phase-in value at working income
    20,000 is the full 720 (the cap binds). -/
theorem supp_phasein_20000 :
    amountMin ⟨720, 1⟩
        (amountMul ⟨27, 100⟩ (amountExcess (d 20000) ⟨1150, 1⟩))
      = ⟨720, 1⟩ := by
  decide

/-- At the band's top endpoint the supplement is exhausted:
    37,044 = 32,244 + 720 / 0.15. -/
theorem supp_zero_at_37044 :
    amountEq (supp3Single (d 20000) (d 37044)) (Amount.ofInt 0)
      = true := by
  decide

/-- Inside the band the supplement is positive: its
    phase-out term is below the 720 cap exactly because
    adjusted net income is below 37,044. -/
theorem supp_pos_in_band (ani : Amount) (hani : Pos ani)
    (hge : ale (⟨32244, 1⟩ : Amount) ani)
    (hlt : ¬ ale (⟨37044, 1⟩ : Amount) ani) :
    ¬ ale (supp3Single (d 20000) ani) (Amount.ofInt 0) := by
  rw [supp3Single_eq, supp_phasein_20000]
  have hE : ¬ ale (⟨4800, 1⟩ : Amount) (amountExcess ani ⟨32244, 1⟩) := by
    intro h4800
    have hle : ale (⟨4800, 1⟩ : Amount) (amountSub ani ⟨32244, 1⟩) :=
      ale_trans (pos_excess hani (pos_lit Nat.one_pos)) h4800
        (excess_le_sub_of_nonneg (sub_nonneg_of_le hge))
    have hraw : (4800 : Int) * ((amountSub ani ⟨32244, 1⟩).den : Int)
        ≤ (amountSub ani ⟨32244, 1⟩).num * (1 : Int) := hle
    simp only [amountSub, natCast_mul', Int.mul_one] at hraw
    have hlt' : ani.num * (1 : Int) < 37044 * (ani.den : Int) :=
      lt_of_not_ale hlt
    omega
  have hnot : ¬ ale (⟨720, 1⟩ : Amount)
      (amountMul ⟨15, 100⟩ (amountExcess ani ⟨32244, 1⟩)) := by
    intro h720
    have hraw : (720 : Int)
        * ((amountMul ⟨15, 100⟩ (amountExcess ani ⟨32244, 1⟩)).den : Int)
        ≤ (amountMul ⟨15, 100⟩ (amountExcess ani ⟨32244, 1⟩)).num
          * (1 : Int) := h720
    simp only [amountMul, natCast_mul'] at hraw
    have h4800 : ale (⟨4800, 1⟩ : Amount)
        (amountExcess ani ⟨32244, 1⟩) := by
      show (4800 : Int) * ((amountExcess ani ⟨32244, 1⟩).den : Int)
          ≤ (amountExcess ani ⟨32244, 1⟩).num * (1 : Int)
      omega
    exact hE h4800
  exact excess_pos_of hnot

/-- Finding 2: the supplement-only band, single, adjusted
    net income 32,244 to 37,044. Throughout it the base is
    zero and the supplement is positive. -/
theorem band_single :
    Band (benefit2Single (d 20000)) (supp3Single (d 20000))
      (⟨32244, 1⟩ : Amount) (⟨37044, 1⟩ : Amount) :=
  fun ani hani hge hlt =>
    ⟨base_zero_of_ge_32244 (d 20000) ani hani hge,
     supp_pos_in_band ani hani hge hlt⟩

/-! ## The secondary earner exemption (finding 3) -/

/-- Finding 3: replacing the spouse's adjusted net income
    by the s. 122.7(1.3)(b) deemed amount (the raw amount
    less the lesser of the spouse's working income and
    14,000) never lowers the family benefit: the deemed
    amount is at most the raw amount, and the benefit is
    antitone in that input. -/
theorem exemption_upward (wi wiS ani aniS : Amount)
    (hwi : Pos wi) (hwiS : Pos wiS) (hani : Pos ani)
    (haniS : Pos aniS)
    (h0wiS : ale (Amount.ofInt 0) wiS)
    (h0aniS : ale (Amount.ofInt 0) aniS) :
    ale (benefit2Family wi wiS ani aniS)
      (benefit2Family wi wiS ani (deemedAniSpouse aniS wiS)) := by
  have hdeem : ale (deemedAniSpouse aniS wiS) aniS := by
    rw [deemedAniSpouse_eq]
    exact excess_le_left h0aniS
      (min_nonneg h0wiS (ale_zero_lit (by omega)))
  exact benefit2Family_antitone_aniS wi wiS ani hwi hwiS hani
    (deemedAniSpouse aniS wiS) aniS
    (pos_excess haniS (pos_min hwiS (pos_lit Nat.one_pos)))
    haniS hdeem

/-! ## No netting (finding 4) -/

/-- The seven s. 122.7 formula rules (the two deeming rules
    of s. 122.7(1.3), the two branches of s. 122.7(2), the
    three branches of s. 122.7(3)) mention only the four
    income variables. -/
theorem entitlement_vars_only :
    UsesOnly (ruleFormula rule_CWB_122_7_1_3a)
        ["wi", "wiS", "ani", "aniS"] ∧
    UsesOnly (ruleFormula rule_CWB_122_7_1_3b)
        ["wi", "wiS", "ani", "aniS"] ∧
    UsesOnly (ruleFormula rule_CWB_122_7_2_single)
        ["wi", "wiS", "ani", "aniS"] ∧
    UsesOnly (ruleFormula rule_CWB_122_7_2_family)
        ["wi", "wiS", "ani", "aniS"] ∧
    UsesOnly (ruleFormula rule_CWB_122_7_3a)
        ["wi", "wiS", "ani", "aniS"] ∧
    UsesOnly (ruleFormula rule_CWB_122_7_3b)
        ["wi", "wiS", "ani", "aniS"] ∧
    UsesOnly (ruleFormula rule_CWB_122_7_3c)
        ["wi", "wiS", "ani", "aniS"] :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Finding 4: the advance formula mentions only the
    preceding year's total ("prev"), and no entitlement
    formula mentions it. The two computations share no
    variable, so nothing in ss. 122.7 to 122.72 nets one
    against the other; any wash-out runs through assessment,
    outside these formulas. -/
theorem nonetting :
    varsOf (ruleFormula rule_CWB_122_72_1) = ["prev"] ∧
    (varsOf (ruleFormula rule_CWB_122_7_1_3a)).contains "prev"
        = false ∧
    (varsOf (ruleFormula rule_CWB_122_7_1_3b)).contains "prev"
        = false ∧
    (varsOf (ruleFormula rule_CWB_122_7_2_single)).contains "prev"
        = false ∧
    (varsOf (ruleFormula rule_CWB_122_7_2_family)).contains "prev"
        = false ∧
    (varsOf (ruleFormula rule_CWB_122_7_3a)).contains "prev"
        = false ∧
    (varsOf (ruleFormula rule_CWB_122_7_3b)).contains "prev"
        = false ∧
    (varsOf (ruleFormula rule_CWB_122_7_3c)).contains "prev"
        = false :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-! ## Exclusivity: not claimed by this regime -/

/-- The base and the supplement are not exclusive: at
    working income 20,000 and adjusted net income 20,000
    both are positive (1,395 and 720, the slice's golden
    cases), so `Exclusive` fails for this pair. The regime
    stacks them by design; the one anti-double-count in the
    block, s. 122.72(3)(b), is a deeming rule about who may
    receive an advance, and carries no formula. -/
theorem cwb_not_exclusive :
    ¬ Exclusive (benefit2Single (d 20000)) (supp3Single (d 20000)) := by
  intro h
  have h2 := h (d 20000)
  have g1 := ale_of_amountEq golden_1_single_max
  have g5 := ale_of_amountEq golden_5_supp
  have p1 : Pos (benefit2Single (d 20000) (d 20000)) := by
    rw [benefit2Single_eq]
    exact pos_excess
      (pos_min (pos_lit Nat.one_pos)
        (pos_mul (pos_lit (by omega))
          (pos_excess (pos_ofInt 20000) (pos_lit Nat.one_pos))))
      (pos_mul (pos_lit (by omega))
        (pos_excess (pos_ofInt 20000) (pos_lit Nat.one_pos)))
  have p5 : Pos (supp3Single (d 20000) (d 20000)) := by
    rw [supp3Single_eq]
    exact pos_excess
      (pos_min (pos_lit Nat.one_pos)
        (pos_mul (pos_lit (by omega))
          (pos_excess (pos_ofInt 20000) (pos_lit Nat.one_pos))))
      (pos_mul (pos_lit (by omega))
        (pos_excess (pos_ofInt 20000) (pos_lit Nat.one_pos)))
  cases h2 with
  | inl hb =>
    have h1 : (1395 : Int)
        * ((benefit2Single (d 20000) (d 20000)).den : Int)
        ≤ (benefit2Single (d 20000) (d 20000)).num * (1 : Int) := g1.2
    have h2' : (benefit2Single (d 20000) (d 20000)).num * (1 : Int)
        ≤ (0 : Int)
          * ((benefit2Single (d 20000) (d 20000)).den : Int) := hb
    have hd : (1 : Int)
        ≤ ((benefit2Single (d 20000) (d 20000)).den : Int) :=
      Int.natCast_pos.mpr p1
    have m := Int.mul_le_mul_of_nonneg_left hd
      (show (0 : Int) ≤ 1395 by omega)
    omega
  | inr hs =>
    have h1 : (720 : Int)
        * ((supp3Single (d 20000) (d 20000)).den : Int)
        ≤ (supp3Single (d 20000) (d 20000)).num * (1 : Int) := g5.2
    have h2' : (supp3Single (d 20000) (d 20000)).num * (1 : Int)
        ≤ (0 : Int)
          * ((supp3Single (d 20000) (d 20000)).den : Int) := hs
    have hd : (1 : Int)
        ≤ ((supp3Single (d 20000) (d 20000)).den : Int) :=
      Int.natCast_pos.mpr p5
    have m := Int.mul_le_mul_of_nonneg_left hd
      (show (0 : Int) ≤ 720 by omega)
    omega

/-! ## What is not proved here: the 15 percent rate as a
    Lipschitz bound

Finding 1's rate claim, in the property layer's form, is
`ClawbackBound (fun ani => amountAdd (benefit2Single wi ani)
(supp3Single wi ani)) ⟨15, 100⟩`: as adjusted net income
rises from x to y, the combined amount falls by at most
15 percent of the rise, for all x ≤ y. It is NOT proved in
this run, and the grid measurement remains the evidence of
record for it (stage 1 summary: maximal marginal clawback
15 percent at every one of the 48,841 grid points).

Where the proof stops: the combined bound decomposes into
the two components, and each component's bound needs the
Lipschitz lemma for excess,

  ale b1 b2 →
    ale (amountSub (amountExcess a b1) (amountExcess a b2))
        (amountSub b2 b1),

(the drop of an excess is at most the drop of its
subtrahend), and its mirror in the first argument. The
four-case branch analysis of that lemma is the missing
work; the case where both floors are inactive is an exact
polynomial identity of degree four in the numerators and
denominators, which the current lemma kit (built for degree
three) does not yet close. What IS proved about the rate
claim: the phase-out terms are exactly rate times excess
(the encoded formulas, benefit2Single_eq and
supp3Single_eq), each component is antitone, and the two
phase-outs are never active at once
(phaseouts_never_stack), which is the structural reason the
combined rate cannot exceed either component's 15 percent.
The Lipschitz lemma is the named next step for whoever
takes the property layer further; the claim must not be
quoted as proved until it lands. -/

end CaLaw.Rules
