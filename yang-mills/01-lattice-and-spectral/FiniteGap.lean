/-
A counterexample to a tempting inference, not a Yang–Mills construction.

For Hₙ := diag(0, 1/(n+1)), write its gap as a positive fraction
with numerator 1 and denominator n+1. Comparisons below use
cross multiplication by positive denominators.
-/

namespace FiniteGap

def gapDenominator (n : Nat) : Nat := n + 1

theorem gap_denominator_pos (n : Nat) : 0 < gapDenominator n :=
  Nat.zero_lt_succ n

/-- Given any strictly positive fraction a/b, some gap is smaller. -/
theorem below_every_positive_rational
    (a b : Nat) (ha : 0 < a) (_hb : 0 < b) :
    ∃ n : Nat, 0 < gapDenominator n ∧ 1 * b < a * gapDenominator n := by
  refine ⟨b, gap_denominator_pos b, ?_⟩
  rw [Nat.one_mul]
  have h₁ : b < gapDenominator b := Nat.lt_succ_self b
  have h₂ : gapDenominator b ≤ a * gapDenominator b := by
    have h := Nat.mul_le_mul_right (gapDenominator b) ha
    simpa only [Nat.one_mul] using h
  exact Nat.lt_of_lt_of_le h₁ h₂

end FiniteGap

#print axioms FiniteGap.below_every_positive_rational
