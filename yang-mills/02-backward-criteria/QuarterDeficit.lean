import Lean

/-!
Scalar rational-grid shadow of the relativistic two-lag quarter test.
D>0 and x=p/D. A quantitative deficit is measured by a positive
integer k with 4 p(D-p)+k² ≤ D², i.e.
x(1-x) ≤ 1/4-(k/(2D))². The endpoint theorem assumes all lower
positive grid factors are reached from any non-vacuum spectral factor.
The mathematical note proves continuous spectral filling using boosts;
it is not formalized here. These theorems do not assert a Wilson bound.
-/
namespace QuarterDeficit

private theorem twice (x : Int) : 2*x=x+x := by
  rw [show (2:Int)=1+1 from rfl, Int.add_mul, Int.one_mul]
private theorem four (x : Int) : 4*x=2*x+2*x := by rw [← Int.add_mul]; rfl

theorem quarter_identity (D p : Int) :
    4*(p*(D-p)) + (2*p-D)*(2*p-D) = D*D := by
  simp only [four, twice, Int.mul_sub, Int.sub_mul, Int.mul_add, Int.add_mul, Int.mul_comm D p]
  omega

theorem exclusion (D p k : Int) (hk : 0 < k)
    (h : 4*(p*(D-p))+k*k ≤ D*D) :
    2*p ≤ D-k ∨ D+k ≤ 2*p := by
  have ident := quarter_identity D p
  by_cases hl : 2*p ≤ D-k
  · exact Or.inl hl
  · right
    by_cases hr : D+k ≤ 2*p
    · exact hr
    · let t := 2*p-D
      have h₁ : 0<k-t := by dsimp [t]; omega
      have h₂ : 0<k+t := by dsimp [t]; omega
      have hm := Int.mul_pos h₁ h₂
      simp only [Int.sub_mul, Int.mul_add, Int.mul_comm t k] at hm
      dsimp [t] at hm
      omega

/-- D=2*d allows 1/2 on this rational grid. Downward spectral filling
below the vacuum kills the upper branch left by the scalar test. -/
theorem below_midpoint_bound (d k : Int) (hd : 0<d) (hk : 0<k)
    (S : Int→Prop)
    (fill : ∀ p r, S p → p<2*d → 0<r → r≤p → S r)
    (test : ∀ p, S p → 4*(p*(2*d-p))+k*k ≤ (2*d)*(2*d))
    (p : Int) (hp : S p) (hnv : p<2*d) : 2*p ≤ 2*d-k := by
  have noMid : ¬ S d := by
    intro hs
    have h := exclusion (2*d) d k hk (test d hs)
    omega
  have ltMid : p<d := by
    by_cases hh : d≤p
    · exact False.elim (noMid (fill p d hp hnv hd hh))
    · omega
  have h := exclusion (2*d) p k hk (test p hp)
  omega

#print axioms quarter_identity
#print axioms exclusion
#print axioms below_midpoint_bound
end QuarterDeficit
