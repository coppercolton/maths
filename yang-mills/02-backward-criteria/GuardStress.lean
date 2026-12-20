import Lean

/-!
Scalar stress tests for the vacuum-annihilating transfer guard.
At q=1/2 and lambda=(n-1)/n (n>4), the guard k=(1-lambda)(q-lambda)
is negative, |k|=(n-2)/(2*n*n), and |k|/(1-lambda)=(n-2)/(2*n).
This core-only file verifies the following integer forms after clearing
positive denominators. It does NOT formalize Yang--Mills, a Hilbert space
spectral theorem, or a claim that a physical slow mode exists.
-/

namespace GuardStress

/-- For every requested positive precision 1/N and every tail J, some n>J
has |k| <= 1/N while |k|/(1-lambda) > 1/4. -/
theorem arbitrarily_small_absolute_not_relative (N J : Nat) :
    ∃ n : Nat, 4 < n ∧ J < n ∧ N*(n-2) ≤ 2*n*n ∧ n < 2*(n-2) := by
  let n := N+J+5
  have hn : N ≤ 2*n := by dsimp [n]; omega
  refine ⟨n, ?_, ?_, Nat.mul_le_mul hn (Nat.sub_le _ _), ?_⟩ <;> dsimp [n] <;> omega

/-- If each of the three positive off-diagonals is 3/4 of its diagonal,
there are no positive rational scaled-diagonal-dominance weights.
Common denominators give these natural-weight constraints. -/
theorem triple_weights_fail (a b c : Nat) (h : 0 < a) :
    ¬(3*(b+c) ≤ 4*a ∧ 3*(a+c) ≤ 4*b ∧ 3*(a+b) ≤ 4*c) := by
  rintro ⟨h1,h2,h3⟩
  omega

#print axioms arbitrarily_small_absolute_not_relative
#print axioms triple_weights_fail
end GuardStress
