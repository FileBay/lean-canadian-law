import CaLaw.Rules

/-!
# CaLaw.Rules.Properties: the property layer

Stage 1 checked the Workers Benefit formulas at 48,841 grid
points. A grid can miss the input where a formula breaks, and
it says nothing about inputs between its points. This file is
the layer above the grid: property kinds stated once, and the
amount-algebra lemmas that let a regime prove them over the
full input range of its typed formulas.

The order on amounts is the core's cross-multiplication order
(`amountLe`), stated here as a proposition (`ale`). One
representation fact shapes the statements: an `Amount` with
denominator zero is not a quantity, and the cross-multiplied
order misbehaves on it (monotonicity of `amountMin` and
`amountMax` through such an amount fails). Properties are
therefore stated over amounts with positive denominators
(`Pos`), which every amount the encodings construct has, and
which any genuine input quantity has. Denominators of
constructed amounts stay positive under every operation (the
`pos_*` lemmas below).

Proof technique, recorded because core Lean has no `ring` or
`nlinarith`: unfold the operation, rewrite the goal and the
hypotheses to raw integer cross-products, multiply hypotheses
by products of denominators (nonnegative) where needed,
rearrange monomials with `ac_rfl`, and close with `omega`.
Where a chain passes through an amount, the cancellation step
is a contradiction against a strict multiple, which is why
the `Pos` hypothesis sits on the amount chained through.
-/


namespace CaLaw.Rules

/-- The cross-multiplication order on amounts, as a
    proposition: `a ≤ b` exactly when `amountLe a b` holds. -/
def ale (a b : Amount) : Prop :=
  a.num * (b.den : Int) ≤ b.num * (a.den : Int)

/-- An amount is a genuine quantity: its denominator is
    positive. Every literal in the encodings satisfies this,
    and the operations preserve it. -/
def Pos (a : Amount) : Prop := 0 < a.den

theorem le_iff (a b : Amount) : amountLe a b = true ↔ ale a b := by
  simp [amountLe, ale]

theorem amountEq_iff {a b : Amount} :
    amountEq a b = true ↔ a.num * (b.den : Int) = b.num * (a.den : Int) := by
  simp [amountEq]

theorem natCast_mul' (m n : Nat) :
    ((m * n : Nat) : Int) = (m : Int) * (n : Int) := by simp

/-- Branch characterisations of `amountMax` and `amountMin`,
    so branch proofs rewrite the operation instead of
    splitting the conditional. -/
theorem max_eq_right_of_le {z a : Amount} (h : amountLe z a = true) :
    amountMax z a = a := by rw [amountMax, if_pos h]

theorem max_eq_left_of_not_le {z a : Amount}
    (h : ¬ amountLe z a = true) :
    amountMax z a = z := by rw [amountMax, if_neg h]

theorem min_eq_left_of_le {z a : Amount} (h : amountLe z a = true) :
    amountMin z a = z := by rw [amountMin, if_pos h]

theorem min_eq_right_of_not_le {z a : Amount}
    (h : ¬ amountLe z a = true) :
    amountMin z a = a := by rw [amountMin, if_neg h]

theorem min_eq_left_of_le' {a z : Amount} (h : amountLe a z = true) :
    amountMin a z = a := by rw [amountMin, if_pos h]

theorem min_eq_right_of_not_le' {a z : Amount}
    (h : ¬ amountLe a z = true) :
    amountMin a z = z := by rw [amountMin, if_neg h]

theorem ale_refl (a : Amount) : ale a a := Int.le_refl _

/-- Amount equality (cross-multiplied) gives the order in
    both directions. -/
theorem ale_of_amountEq {a b : Amount} (h : amountEq a b = true) :
    ale a b ∧ ale b a := by
  have h' : a.num * (b.den : Int) = b.num * (a.den : Int) :=
    amountEq_iff.mp h
  exact ⟨Int.le_of_eq h', Int.le_of_eq h'.symm⟩

/-- Positivity of denominators is preserved by the
    operations. -/
theorem pos_add {a b : Amount} (ha : Pos a) (hb : Pos b) :
    Pos (amountAdd a b) := Nat.mul_pos ha hb

theorem pos_sub {a b : Amount} (ha : Pos a) (hb : Pos b) :
    Pos (amountSub a b) := Nat.mul_pos ha hb

theorem pos_mul {a b : Amount} (ha : Pos a) (hb : Pos b) :
    Pos (amountMul a b) := Nat.mul_pos ha hb

theorem pos_min {a b : Amount} (ha : Pos a) (hb : Pos b) :
    Pos (amountMin a b) := by
  unfold amountMin
  split
  · exact ha
  · exact hb

theorem pos_max {a b : Amount} (ha : Pos a) (hb : Pos b) :
    Pos (amountMax a b) := by
  unfold amountMax
  split
  · exact hb
  · exact ha

theorem pos_excess {a b : Amount} (ha : Pos a) (hb : Pos b) :
    Pos (amountExcess a b) :=
  pos_max (show Pos (Amount.ofInt 0) from Nat.one_pos) (pos_sub ha hb)

/-- Nonnegativity in the order is nonnegativity of the
    numerator. -/
theorem ale_zero_iff {a : Amount} :
    ale (Amount.ofInt 0) a ↔ 0 ≤ a.num := by
  constructor
  · intro h
    have h' : (0 : Int) * (a.den : Int) ≤ a.num * (1 : Int) := h
    simpa using h'
  · intro h
    show (0 : Int) * (a.den : Int) ≤ a.num * (1 : Int)
    simpa using h

/-- From `¬ ale a b`, the strict cross-product inequality. -/
theorem lt_of_not_ale {a b : Amount} (h : ¬ ale a b) :
    b.num * (a.den : Int) < a.num * (b.den : Int) := by
  have h' : ¬ (a.num * (b.den : Int) ≤ b.num * (a.den : Int)) := h
  omega

/-- Subtraction is monotone in its left argument. No
    positivity is needed: the fixed denominator only ever
    appears squared in the multiplier. -/
theorem sub_mono_left {a b c : Amount} (h : ale a b) :
    ale (amountSub a c) (amountSub b c) := by
  have h' : a.num * (b.den : Int) ≤ b.num * (a.den : Int) := h
  show (amountSub a c).num * ((amountSub b c).den : Int)
      ≤ (amountSub b c).num * ((amountSub a c).den : Int)
  simp only [amountSub, natCast_mul', Int.sub_mul]
  have hmul := Int.mul_le_mul_of_nonneg_right h'
    (show (0 : Int) ≤ (c.den : Int) * (c.den : Int) from
      Int.mul_nonneg (Int.natCast_nonneg _) (Int.natCast_nonneg _))
  have e1 : a.num * (c.den : Int) * (b.den * (c.den : Int))
      = a.num * (b.den : Int) * ((c.den : Int) * (c.den : Int)) := by ac_rfl
  have e2 : b.num * (c.den : Int) * (a.den * (c.den : Int))
      = b.num * (a.den : Int) * ((c.den : Int) * (c.den : Int)) := by ac_rfl
  have e3 : c.num * (a.den : Int) * (b.den * (c.den : Int))
      = c.num * (b.den : Int) * (a.den * (c.den : Int)) := by ac_rfl
  omega

/-- Subtraction is antitone in its right argument. -/
theorem sub_anti_right {a b c : Amount} (h : ale a b) :
    ale (amountSub c b) (amountSub c a) := by
  have h' : a.num * (b.den : Int) ≤ b.num * (a.den : Int) := h
  show (amountSub c b).num * ((amountSub c a).den : Int)
      ≤ (amountSub c a).num * ((amountSub c b).den : Int)
  simp only [amountSub, natCast_mul', Int.sub_mul]
  have hmul := Int.mul_le_mul_of_nonneg_right h'
    (show (0 : Int) ≤ (c.den : Int) * (c.den : Int) from
      Int.mul_nonneg (Int.natCast_nonneg _) (Int.natCast_nonneg _))
  have e1 : c.num * (b.den : Int) * ((c.den : Int) * (a.den : Int))
      = c.num * (a.den : Int) * ((c.den : Int) * (b.den : Int)) := by ac_rfl
  have e2 : b.num * (c.den : Int) * ((c.den : Int) * (a.den : Int))
      = b.num * (a.den : Int) * ((c.den : Int) * (c.den : Int)) := by ac_rfl
  have e3 : a.num * (c.den : Int) * ((c.den : Int) * (b.den : Int))
      = a.num * (b.den : Int) * ((c.den : Int) * (c.den : Int)) := by ac_rfl
  omega

/-- Maximum is monotone in its right argument. The amount
    chained through needs a positive denominator: with a zero
    denominator the cross-multiplied order is not transitive
    through it, and the statement is false. -/
theorem max_mono_right {z a b : Amount} (hb : Pos b) (h : ale a b) :
    ale (amountMax z a) (amountMax z b) := by
  have h' : a.num * (b.den : Int) ≤ b.num * (a.den : Int) := h
  by_cases h1 : amountLe z a = true
  · by_cases h2 : amountLe z b = true
    · rw [max_eq_right_of_le h1, max_eq_right_of_le h2]
      exact h
    · rw [max_eq_right_of_le h1, max_eq_left_of_not_le h2]
      rw [le_iff] at h2
      have hz := lt_of_not_ale h2
      show a.num * (z.den : Int) ≤ z.num * (a.den : Int)
      have m1 := Int.mul_le_mul_of_nonneg_right h'
        (show (0 : Int) ≤ (z.den : Int) from Int.natCast_nonneg _)
      have m2 := Int.mul_le_mul_of_nonneg_right (Int.le_of_lt hz)
        (show (0 : Int) ≤ (a.den : Int) from Int.natCast_nonneg _)
      have e1 : a.num * (z.den : Int) * (b.den : Int)
          = a.num * (b.den : Int) * (z.den : Int) := by ac_rfl
      have e2 : b.num * (z.den : Int) * (a.den : Int)
          = b.num * (a.den : Int) * (z.den : Int) := by ac_rfl
      have e3 : z.num * (b.den : Int) * (a.den : Int)
          = z.num * (a.den : Int) * (b.den : Int) := by ac_rfl
      by_cases hc : a.num * (z.den : Int) ≤ z.num * (a.den : Int)
      · exact hc
      · have hcon' : z.num * (a.den : Int) < a.num * (z.den : Int) := by
          omega
        have m3 := Int.mul_lt_mul_of_pos_right hcon'
          (show (0 : Int) < (b.den : Int) from
            Int.natCast_pos.mpr (show 0 < b.den from hb))
        omega
  · by_cases h2 : amountLe z b = true
    · rw [max_eq_left_of_not_le h1, max_eq_right_of_le h2]
      rw [le_iff] at h2
      exact h2
    · rw [max_eq_left_of_not_le h1, max_eq_left_of_not_le h2]
      exact ale_refl z

/-- Minimum is monotone in its right argument; the amount
    chained through is the left argument of the comparison,
    whose denominator must be positive. -/
theorem min_mono_right {z a b : Amount} (ha : Pos a) (h : ale a b) :
    ale (amountMin z a) (amountMin z b) := by
  have h' : a.num * (b.den : Int) ≤ b.num * (a.den : Int) := h
  by_cases h1 : amountLe z a = true
  · by_cases h2 : amountLe z b = true
    · rw [min_eq_left_of_le h1, min_eq_left_of_le h2]
      exact ale_refl z
    · rw [min_eq_left_of_le h1, min_eq_right_of_not_le h2]
      rw [le_iff] at h1
      have h1' : z.num * (a.den : Int) ≤ a.num * (z.den : Int) := h1
      show z.num * (b.den : Int) ≤ b.num * (z.den : Int)
      have m1 := Int.mul_le_mul_of_nonneg_right h1'
        (show (0 : Int) ≤ (b.den : Int) from Int.natCast_nonneg _)
      have m2 := Int.mul_le_mul_of_nonneg_right h'
        (show (0 : Int) ≤ (z.den : Int) from Int.natCast_nonneg _)
      have e1 : z.num * (b.den : Int) * (a.den : Int)
          = z.num * (a.den : Int) * (b.den : Int) := by ac_rfl
      have e2 : a.num * (b.den : Int) * (z.den : Int)
          = a.num * (z.den : Int) * (b.den : Int) := by ac_rfl
      have e3 : b.num * (z.den : Int) * (a.den : Int)
          = b.num * (a.den : Int) * (z.den : Int) := by ac_rfl
      by_cases hc : z.num * (b.den : Int) ≤ b.num * (z.den : Int)
      · exact hc
      · have hcon' : b.num * (z.den : Int) < z.num * (b.den : Int) := by
          omega
        have m3 := Int.mul_lt_mul_of_pos_right hcon'
          (show (0 : Int) < (a.den : Int) from
            Int.natCast_pos.mpr (show 0 < a.den from ha))
        omega
  · by_cases h2 : amountLe z b = true
    · rw [min_eq_right_of_not_le h1, min_eq_left_of_le h2]
      have h1' : ¬ ale z a := fun hh => h1 ((le_iff z a).mpr hh)
      have hz := lt_of_not_ale h1'
      exact Int.le_of_lt hz
    · rw [min_eq_right_of_not_le h1, min_eq_right_of_not_le h2]
      exact h

/-- Minimum is monotone in its left argument. -/
theorem min_mono_left {z a b : Amount} (ha : Pos a) (h : ale a b) :
    ale (amountMin a z) (amountMin b z) := by
  have h' : a.num * (b.den : Int) ≤ b.num * (a.den : Int) := h
  by_cases h1 : amountLe a z = true
  · by_cases h2 : amountLe b z = true
    · rw [min_eq_left_of_le' h1, min_eq_left_of_le' h2]
      exact h
    · rw [min_eq_left_of_le' h1, min_eq_right_of_not_le' h2]
      rw [le_iff] at h1
      exact h1
  · by_cases h2 : amountLe b z = true
    · rw [min_eq_right_of_not_le' h1, min_eq_left_of_le' h2]
      have h1' : ¬ ale a z := fun hh => h1 ((le_iff a z).mpr hh)
      have hz := lt_of_not_ale h1'
      show z.num * (b.den : Int) ≤ b.num * (z.den : Int)
      have m1 := Int.mul_le_mul_of_nonneg_right (Int.le_of_lt hz)
        (show (0 : Int) ≤ (b.den : Int) from Int.natCast_nonneg _)
      have m2 := Int.mul_le_mul_of_nonneg_right h'
        (show (0 : Int) ≤ (z.den : Int) from Int.natCast_nonneg _)
      have e1 : z.num * (b.den : Int) * (a.den : Int)
          = z.num * (a.den : Int) * (b.den : Int) := by ac_rfl
      have e2 : a.num * (b.den : Int) * (z.den : Int)
          = a.num * (z.den : Int) * (b.den : Int) := by ac_rfl
      have e3 : b.num * (z.den : Int) * (a.den : Int)
          = b.num * (a.den : Int) * (z.den : Int) := by ac_rfl
      by_cases hc : z.num * (b.den : Int) ≤ b.num * (z.den : Int)
      · exact hc
      · have hcon' : b.num * (z.den : Int) < z.num * (b.den : Int) := by
          omega
        have m3 := Int.mul_lt_mul_of_pos_right hcon'
          (show (0 : Int) < (a.den : Int) from
            Int.natCast_pos.mpr (show 0 < a.den from ha))
        omega
    · rw [min_eq_right_of_not_le' h1, min_eq_right_of_not_le' h2]
      exact ale_refl z

/-- The minimum is at most its left argument. -/
theorem min_le_left {a b : Amount} : ale (amountMin a b) a := by
  by_cases h1 : amountLe a b = true
  · rw [min_eq_left_of_le' h1]
    exact ale_refl a
  · rw [min_eq_right_of_not_le' h1]
    have h1' : ¬ ale a b := fun hh => h1 ((le_iff a b).mpr hh)
    have hz := lt_of_not_ale h1'
    exact Int.le_of_lt hz

/-- The minimum is at most its right argument. -/
theorem min_le_right {a b : Amount} : ale (amountMin a b) b := by
  by_cases h1 : amountLe a b = true
  · rw [min_eq_left_of_le' h1]
    exact (le_iff a b).mp h1
  · rw [min_eq_right_of_not_le' h1]
    exact ale_refl b

/-- Multiplication by a nonnegative amount is monotone. -/
theorem mul_mono_right {r a b : Amount} (hr : ale (Amount.ofInt 0) r)
    (h : ale a b) :
    ale (amountMul r a) (amountMul r b) := by
  have hr' : 0 ≤ r.num := ale_zero_iff.mp hr
  have h' : a.num * (b.den : Int) ≤ b.num * (a.den : Int) := h
  show (amountMul r a).num * ((amountMul r b).den : Int)
      ≤ (amountMul r b).num * ((amountMul r a).den : Int)
  simp only [amountMul, natCast_mul']
  have hmul := Int.mul_le_mul_of_nonneg_right h'
    (show (0 : Int) ≤ r.num * (r.den : Int) from
      Int.mul_nonneg hr' (Int.natCast_nonneg _))
  have e1 : r.num * a.num * (r.den * (b.den : Int))
      = a.num * (b.den : Int) * (r.num * (r.den : Int)) := by ac_rfl
  have e2 : r.num * b.num * (r.den * (a.den : Int))
      = b.num * (a.den : Int) * (r.num * (r.den : Int)) := by ac_rfl
  omega

/-- A product of nonnegative amounts is nonnegative. -/
theorem mul_nonneg {r a : Amount} (hr : ale (Amount.ofInt 0) r)
    (ha : ale (Amount.ofInt 0) a) :
    ale (Amount.ofInt 0) (amountMul r a) := by
  have hr' : 0 ≤ r.num := ale_zero_iff.mp hr
  have ha' : 0 ≤ a.num := ale_zero_iff.mp ha
  show (0 : Int) * ((amountMul r a).den : Int)
      ≤ (amountMul r a).num * (1 : Int)
  simp only [amountMul, natCast_mul']
  have h := Int.mul_nonneg hr' ha'
  omega

/-- The minimum of two nonnegative amounts is
    nonnegative. -/
theorem min_nonneg {a b : Amount} (ha : ale (Amount.ofInt 0) a)
    (hb : ale (Amount.ofInt 0) b) :
    ale (Amount.ofInt 0) (amountMin a b) := by
  by_cases h1 : amountLe a b = true
  · rw [min_eq_left_of_le' h1]
    exact ha
  · rw [min_eq_right_of_not_le' h1]
    exact hb

/-- Excess is never negative: the floor property of the
    statute's "amount, if any" shape. -/
theorem excess_nonneg {a b : Amount} :
    ale (Amount.ofInt 0) (amountExcess a b) := by
  by_cases h1 : amountLe (Amount.ofInt 0) (amountSub a b) = true
  · rw [amountExcess, max_eq_right_of_le h1]
    exact (le_iff _ _).mp h1
  · rw [amountExcess, max_eq_left_of_not_le h1]
    exact ale_refl _

/-- Excess is monotone in its left argument. -/
theorem excess_mono_left {a1 a2 b : Amount} (ha2 : Pos a2) (hb : Pos b)
    (h : ale a1 a2) :
    ale (amountExcess a1 b) (amountExcess a2 b) :=
  max_mono_right (pos_sub ha2 hb) (sub_mono_left h)

/-- Excess is antitone in its right argument. -/
theorem excess_anti_right {a b1 b2 : Amount} (ha : Pos a) (hb1 : Pos b1)
    (h : ale b1 b2) :
    ale (amountExcess a b2) (amountExcess a b1) :=
  max_mono_right (pos_sub ha hb1) (sub_anti_right h)

/-- Excess of a smaller by a larger is zero-valued. -/
theorem excess_eq_zero {a b : Amount} (h : ale a b) :
    amountEq (amountExcess a b) (Amount.ofInt 0) = true := by
  have h' : a.num * (b.den : Int) ≤ b.num * (a.den : Int) := h
  by_cases h1 : amountLe (Amount.ofInt 0) (amountSub a b) = true
  · rw [amountExcess, max_eq_right_of_le h1]
    rw [le_iff] at h1
    have hs : (0 : Int) * ((amountSub a b).den : Int)
        ≤ (amountSub a b).num * (1 : Int) := h1
    simp only [amountSub, natCast_mul', Int.sub_mul] at hs
    rw [amountEq_iff]
    show (amountSub a b).num * (1 : Int)
        = (0 : Int) * ((amountSub a b).den : Int)
    simp only [amountSub, natCast_mul', Int.sub_mul]
    omega
  · rw [amountExcess, max_eq_left_of_not_le h1]
    decide

/-- Excess is at most its left argument, when both arguments
    are nonnegative. -/
theorem excess_le_left {a b : Amount}
    (h0a : ale (Amount.ofInt 0) a) (h0b : ale (Amount.ofInt 0) b) :
    ale (amountExcess a b) a := by
  have hb' : 0 ≤ b.num := ale_zero_iff.mp h0b
  by_cases h1 : amountLe (Amount.ofInt 0) (amountSub a b) = true
  · rw [amountExcess, max_eq_right_of_le h1]
    show (amountSub a b).num * (a.den : Int)
        ≤ a.num * ((amountSub a b).den : Int)
    simp only [amountSub, natCast_mul', Int.sub_mul]
    have m := Int.mul_nonneg
      (Int.mul_nonneg hb' (Int.natCast_nonneg a.den))
      (Int.natCast_nonneg a.den)
    have e1 : a.num * (b.den : Int) * (a.den : Int)
        = a.num * ((a.den : Int) * (b.den : Int)) := by ac_rfl
    omega
  · rw [amountExcess, max_eq_left_of_not_le h1]
    exact h0a

/-- A sum is monotone in its left argument. -/
theorem add_mono_left {a b c : Amount} (h : ale a b) :
    ale (amountAdd a c) (amountAdd b c) := by
  have h' : a.num * (b.den : Int) ≤ b.num * (a.den : Int) := h
  show (amountAdd a c).num * ((amountAdd b c).den : Int)
      ≤ (amountAdd b c).num * ((amountAdd a c).den : Int)
  simp only [amountAdd, natCast_mul', Int.add_mul]
  have hmul := Int.mul_le_mul_of_nonneg_right h'
    (show (0 : Int) ≤ (c.den : Int) * (c.den : Int) from
      Int.mul_nonneg (Int.natCast_nonneg _) (Int.natCast_nonneg _))
  have e1 : a.num * (c.den : Int) * (b.den * (c.den : Int))
      = a.num * (b.den : Int) * ((c.den : Int) * (c.den : Int)) := by ac_rfl
  have e2 : b.num * (c.den : Int) * (a.den * (c.den : Int))
      = b.num * (a.den : Int) * ((c.den : Int) * (c.den : Int)) := by ac_rfl
  have e3 : c.num * (a.den : Int) * (b.den * (c.den : Int))
      = c.num * (b.den : Int) * (a.den * (c.den : Int)) := by ac_rfl
  omega

/-- Transitivity of the order through a whole-number amount.
    Through a literal the multiplied-through chain needs no
    cancellation, so no positivity is required. Most chains
    in the regime proofs pass through statutory literals
    (caps and thresholds), which is why this form suffices. -/
theorem ale_trans_lit {a b : Amount} (n : Int)
    (h1 : ale a (Amount.ofInt n)) (h2 : ale (Amount.ofInt n) b) :
    ale a b := by
  have h1' : a.num * (1 : Int) ≤ n * (a.den : Int) := h1
  have h2' : n * (b.den : Int) ≤ b.num * (1 : Int) := h2
  show a.num * (b.den : Int) ≤ b.num * (a.den : Int)
  have m1 := Int.mul_le_mul_of_nonneg_right h1'
    (show (0 : Int) ≤ (b.den : Int) from Int.natCast_nonneg _)
  have m2 := Int.mul_le_mul_of_nonneg_right h2'
    (show (0 : Int) ≤ (a.den : Int) from Int.natCast_nonneg _)
  simp only [Int.mul_one] at m1 m2
  have e2 : n * (b.den : Int) * (a.den : Int)
      = n * (a.den : Int) * (b.den : Int) := by ac_rfl
  omega

/-- Transitivity of the order through an amount with a
    positive denominator. The cancellation step is a
    contradiction against a strict multiple, as in
    `max_mono_right`. -/
theorem ale_trans {a b c : Amount} (hb : Pos b)
    (h1 : ale a b) (h2 : ale b c) : ale a c := by
  have h1' : a.num * (b.den : Int) ≤ b.num * (a.den : Int) := h1
  have h2' : b.num * (c.den : Int) ≤ c.num * (b.den : Int) := h2
  show a.num * (c.den : Int) ≤ c.num * (a.den : Int)
  have m1 := Int.mul_le_mul_of_nonneg_right h1'
    (show (0 : Int) ≤ (c.den : Int) from Int.natCast_nonneg _)
  have m2 := Int.mul_le_mul_of_nonneg_right h2'
    (show (0 : Int) ≤ (a.den : Int) from Int.natCast_nonneg _)
  have e1 : a.num * (c.den : Int) * (b.den : Int)
      = a.num * (b.den : Int) * (c.den : Int) := by ac_rfl
  have e2 : b.num * (a.den : Int) * (c.den : Int)
      = b.num * (c.den : Int) * (a.den : Int) := by ac_rfl
  have e3 : c.num * (a.den : Int) * (b.den : Int)
      = c.num * (b.den : Int) * (a.den : Int) := by ac_rfl
  by_cases hc : a.num * (c.den : Int) ≤ c.num * (a.den : Int)
  · exact hc
  · have hcon' : c.num * (a.den : Int) < a.num * (c.den : Int) := by
      omega
    have m3 := Int.mul_lt_mul_of_pos_right hcon'
      (show (0 : Int) < (b.den : Int) from
        Int.natCast_pos.mpr (show 0 < b.den from hb))
    omega

/-- If `b` exceeds `a` strictly (in the order's negation),
    the excess of `a` over `b` is positive: not at most
    zero. -/
theorem excess_pos_of {a b : Amount} (h2 : ¬ ale a b) :
    ¬ ale (amountExcess a b) (Amount.ofInt 0) := by
  have hlt := lt_of_not_ale h2
  by_cases h1 : amountLe (Amount.ofInt 0) (amountSub a b) = true
  · rw [amountExcess, max_eq_right_of_le h1]
    intro hle
    have hle' : (amountSub a b).num * (1 : Int)
        ≤ (0 : Int) * ((amountSub a b).den : Int) := hle
    simp only [amountSub, natCast_mul', Int.sub_mul] at hlt hle'
    omega
  · rw [amountExcess, max_eq_left_of_not_le h1]
    have h1' : ¬ ale (Amount.ofInt 0) (amountSub a b) :=
      fun hh => h1 ((le_iff _ _).mpr hh)
    have hlt2 := lt_of_not_ale h1'
    have hfalse : False := by
      simp only [amountSub, natCast_mul', Int.sub_mul,
        Amount.ofInt] at hlt2
      omega
    exact hfalse.elim

/-- Excess over a literal threshold is bounded below by a
    literal, from a bound on the input: if `a ≥ t + k` then
    the amount by which `a` exceeds `t` is at least `k`.
    This is the arithmetic heart of abutment: a phase-out
    that starts at `t` with cap `C` and rate `r` has fully
    consumed the cap at `t + C/r`. -/
theorem excess_ge_lit {a : Amount} (ha : Pos a) {t k : Int}
    (h : ale (Amount.ofInt (t + k)) a) :
    ale (Amount.ofInt k) (amountExcess a (Amount.ofInt t)) := by
  have h' : (t + k) * (a.den : Int) ≤ a.num * (1 : Int) := h
  have hden : (1 : Int) ≤ (a.den : Int) :=
    Int.natCast_pos.mpr (show 0 < a.den from ha)
  have e0 : (t + k) * (a.den : Int)
      = t * (a.den : Int) + k * (a.den : Int) := Int.add_mul _ _ _
  by_cases h1 : amountLe (Amount.ofInt 0)
      (amountSub a (Amount.ofInt t)) = true
  · rw [amountExcess, max_eq_right_of_le h1]
    show k * ((amountSub a (Amount.ofInt t)).den : Int)
        ≤ (amountSub a (Amount.ofInt t)).num * (1 : Int)
    have hcast : ((1 : Nat) : Int) = 1 := rfl
    simp only [amountSub, natCast_mul', Int.sub_mul, Amount.ofInt,
      hcast, Int.mul_one, Int.one_mul]
    omega
  · rw [amountExcess, max_eq_left_of_not_le h1]
    have h1' : ¬ ale (Amount.ofInt 0) (amountSub a (Amount.ofInt t)) :=
      fun hh => h1 ((le_iff _ _).mpr hh)
    have hlt2 := lt_of_not_ale h1'
    simp only [amountSub, natCast_mul', Int.sub_mul,
      Amount.ofInt] at hlt2
    show k * (1 : Int) ≤ (0 : Int) * (1 : Int)
    by_cases hk : k ≤ 0
    · omega
    · have hknn : (0 : Int) ≤ k * (a.den : Int) :=
        Int.mul_nonneg (by omega) (Int.natCast_nonneg _)
      omega

/-- Subtracting a nonpositive amount does not decrease:
    `a ≤ a - b` when `b ≤ 0`. -/
theorem sub_ge_left_of_nonpos {a b : Amount}
    (hb : ale b (Amount.ofInt 0)) : ale a (amountSub a b) := by
  have hb' : b.num * (1 : Int) ≤ (0 : Int) * (b.den : Int) := hb
  show a.num * ((amountSub a b).den : Int)
      ≤ (amountSub a b).num * (a.den : Int)
  simp only [amountSub, natCast_mul', Int.sub_mul]
  have m : b.num * ((a.den : Int) * (a.den : Int)) ≤ 0 :=
    Int.mul_nonpos_of_nonpos_of_nonneg (by omega)
      (Int.mul_nonneg (Int.natCast_nonneg _) (Int.natCast_nonneg _))
  have e1 : a.num * (b.den : Int) * (a.den : Int)
      = a.num * ((a.den : Int) * (b.den : Int)) := by ac_rfl
  have e2 : b.num * (a.den : Int) * (a.den : Int)
      = b.num * ((a.den : Int) * (a.den : Int)) := by ac_rfl
  omega

/-- A subtraction is at most the excess over the same
    subtrahend, when the subtraction is nonnegative. -/
theorem sub_le_excess {a b : Amount}
    (h : ale (Amount.ofInt 0) (amountSub a b)) :
    ale (amountSub a b) (amountExcess a b) := by
  by_cases h1 : amountLe (Amount.ofInt 0) (amountSub a b) = true
  · rw [amountExcess, max_eq_right_of_le h1]
    exact ale_refl _
  · rw [amountExcess, max_eq_left_of_not_le h1]
    have h1' : ¬ ale (Amount.ofInt 0) (amountSub a b) :=
      fun hh => h1 ((le_iff _ _).mpr hh)
    have hlt := lt_of_not_ale h1'
    show (amountSub a b).num * (1 : Int)
        ≤ (0 : Int) * ((amountSub a b).den : Int)
    simp only [Amount.ofInt] at hlt
    omega

/-- A sum is monotone in its right argument. -/
theorem add_mono_right {a b c : Amount} (h : ale a b) :
    ale (amountAdd c a) (amountAdd c b) := by
  have h' : a.num * (b.den : Int) ≤ b.num * (a.den : Int) := h
  show (amountAdd c a).num * ((amountAdd c b).den : Int)
      ≤ (amountAdd c b).num * ((amountAdd c a).den : Int)
  simp only [amountAdd, natCast_mul', Int.add_mul]
  have hmul := Int.mul_le_mul_of_nonneg_right h'
    (show (0 : Int) ≤ (c.den : Int) * (c.den : Int) from
      Int.mul_nonneg (Int.natCast_nonneg _) (Int.natCast_nonneg _))
  have e1 : c.num * (a.den : Int) * ((c.den : Int) * (b.den : Int))
      = c.num * (b.den : Int) * ((c.den : Int) * (a.den : Int)) := by ac_rfl
  have e2 : a.num * (c.den : Int) * ((c.den : Int) * (b.den : Int))
      = a.num * (b.den : Int) * ((c.den : Int) * (c.den : Int)) := by ac_rfl
  have e3 : b.num * (c.den : Int) * ((c.den : Int) * (a.den : Int))
      = b.num * (a.den : Int) * ((c.den : Int) * (c.den : Int)) := by ac_rfl
  omega

/-- A subtraction is nonnegative exactly when the subtrahend
    is at most the minuend (one direction). -/
theorem sub_nonneg_of_le {a b : Amount} (h : ale b a) :
    ale (Amount.ofInt 0) (amountSub a b) := by
  have h' : b.num * (a.den : Int) ≤ a.num * (b.den : Int) := h
  show (0 : Int) * ((amountSub a b).den : Int)
      ≤ (amountSub a b).num * (1 : Int)
  simp only [amountSub, natCast_mul', Int.sub_mul]
  omega

/-- Excess is at most the plain subtraction, when the
    subtraction is nonnegative (there the floor does not
    bind). -/
theorem excess_le_sub_of_nonneg {a b : Amount}
    (h : ale (Amount.ofInt 0) (amountSub a b)) :
    ale (amountExcess a b) (amountSub a b) := by
  by_cases h1 : amountLe (Amount.ofInt 0) (amountSub a b) = true
  · rw [amountExcess, max_eq_right_of_le h1]
    exact ale_refl _
  · rw [amountExcess, max_eq_left_of_not_le h1]
    exact h

/-- Adding zero changes nothing, as amount equality. -/
theorem add_zero_amountEq {a : Amount} :
    amountEq (amountAdd a (Amount.ofInt 0)) a = true := by
  rw [amountEq_iff]
  have hcast : ((1 : Nat) : Int) = 1 := rfl
  simp only [amountAdd, natCast_mul', Amount.ofInt, hcast,
    Int.mul_one, Int.one_mul, Int.zero_mul, Int.add_zero]

/-- Excess over a sum with a zero summand is the excess over
    the other summand, in both directions of the order. -/
theorem excess_add_zero {a b : Amount} (ha : Pos a) (hb : Pos b) :
    ale (amountExcess (amountAdd a (Amount.ofInt 0)) b)
        (amountExcess a b) ∧
    ale (amountExcess a b)
        (amountExcess (amountAdd a (Amount.ofInt 0)) b) := by
  have heq := ale_of_amountEq (add_zero_amountEq (a := a))
  exact ⟨excess_mono_left ha hb heq.1,
    excess_mono_left (pos_add ha (show Pos (Amount.ofInt 0) from
      Nat.one_pos)) hb heq.2⟩

/-! ## Property kinds

A regime's evaluation functions are stated over one varying
input at a time (the other inputs fixed), which is the shape
the statements below take. A block states its properties
with these definitions and proves them over the full input
range, or records exactly where the proof stops. -/

/-- Floor: a computed amount is never negative, at any
    input. -/
def Floor (f : Amount → Amount) : Prop :=
  ∀ x, ale (Amount.ofInt 0) (f x)

/-- Monotonicity (phase-in shape): the computed amount never
    falls as the input rises. The varying inputs are genuine
    quantities (`Pos`), as everywhere in this layer. -/
def Monotone (f : Amount → Amount) : Prop :=
  ∀ x y, Pos x → Pos y → ale x y → ale (f x) (f y)

/-- Monotonicity (phase-out shape): the computed amount
    never rises as the input rises. -/
def Antitone (f : Amount → Amount) : Prop :=
  ∀ x y, Pos x → Pos y → ale x y → ale (f y) (f x)

/-- Abutment: two phase-outs meet at `point` without
    stacking. At and past the point the first component is
    zero; at and before the point the second component is
    still at its full (un-phased-out) value `gFull`. Between
    the two statements, at no input are both components
    being clawed back at once. -/
def Abuts (f g gFull : Amount → Amount) (point : Amount) : Prop :=
  (∀ x, Pos x → ale point x → amountEq (f x) (Amount.ofInt 0) = true) ∧
  (∀ x, Pos x → ale x point →
    ale (g x) (gFull x) ∧ ale (gFull x) (g x))

/-- Exclusivity: two components never both pay on the same
    input; at every input at least one of them is
    zero-valued. A regime states this only where the statute
    claims it. -/
def Exclusive (f g : Amount → Amount) : Prop :=
  ∀ x, ale (f x) (Amount.ofInt 0) ∨ ale (g x) (Amount.ofInt 0)

/-- Band existence: throughout `[lo, hi)` the first
    component is zero and the second is positive, so the
    second component alone pays in the band. -/
def Band (f g : Amount → Amount) (lo hi : Amount) : Prop :=
  ∀ x, Pos x → ale lo x → ¬ ale hi x →
    amountEq (f x) (Amount.ofInt 0) = true ∧
    ¬ ale (g x) (Amount.ofInt 0)

/-- Clawback bound: as the input rises from `x` to `y`, the
    computed amount falls by at most the fraction `r` of the
    rise. Stated as the maximal combined clawback rate of a
    regime, with `f` the combined amount. -/
def ClawbackBound (f : Amount → Amount) (r : Amount) : Prop :=
  ∀ x y, Pos x → Pos y → ale x y →
    ale (amountSub (f x) (f y)) (amountMul r (amountSub y x))

/-- The variables an expression mentions, in traversal
    order. -/
def varsOf : Expr → List String
  | .lit _ => []
  | .var n => [n]
  | .add a b => varsOf a ++ varsOf b
  | .sub a b => varsOf a ++ varsOf b
  | .mul a b => varsOf a ++ varsOf b
  | .rate _ e => varsOf e
  | .lesser a b => varsOf a ++ varsOf b
  | .greater a b => varsOf a ++ varsOf b
  | .excess a b => varsOf a ++ varsOf b

/-- An expression uses only the named variables: the shape
    of a no-netting statement, where one regime's formulas
    must not mention another regime's computed amount. -/
def UsesOnly (e : Expr) (vs : List String) : Prop :=
  (varsOf e).all (fun v => vs.contains v) = true

end CaLaw.Rules
