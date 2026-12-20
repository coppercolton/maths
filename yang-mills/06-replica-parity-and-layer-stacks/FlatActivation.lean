import Lean

/-! The exact finite Walsh table of a flat commuting SU(2) plaquette pair.
The signs below are after multiplying the swap signs by the oriented link
angles' signs. Gauge-field realization and Boltzmann exponentiation are
described separately; this file checks only the finite arithmetic. -/
namespace FlatActivation

def z (b : Bool) : Int := if b then 1 else -1

def count (a b c d : Bool) : Int := z a+z b+z c+z d

/-- 2 cos(π (t₁+t₂+t₃+t₄)/4), for these four ±1 signs. -/
def energy (a b c d : Bool) : Int :=
  if count a b c d=0 then 2
  else if count a b c d=4 ∨ count a b c d=(-4) then -2 else 0

def pairs (a b c d : Bool) : Int :=
  z a*z b+z a*z c+z a*z d+z b*z c+z b*z d+z c*z d

/-- In t-coordinates all six pair coefficients are −1/2, the quartic
coefficient is +1/2, and the constant is also +1/2. -/
theorem exact_walsh_table (a b c d : Bool) :
    2*energy a b c d = 1-pairs a b c d+z a*z b*z c*z d := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem flat_vs_minimum :
    energy true true false false = 2 ∧ energy true true true true = (-2) ∧
    (∀ a b c d, -2≤energy a b c d) := by
  refine ⟨by decide,by decide,?_⟩
  intro a b c d
  cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- At the actual flat assignment (+,+,−,−), edges 13,14,23 are satisfied
negative pair interactions. Activating just these three forces a toggle
to be constant over all four indices. -/
theorem spanning_satisfied_pairs :
    z true*z false=(-1) ∧
    (∀ a b c d : Bool,
      Bool.xor a c=false → Bool.xor a d=false → Bool.xor b c=false →
      a=b ∧ b=c ∧ c=d) := by
  refine ⟨by decide,?_⟩
  intro a b c d
  cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- For three independent satisfied marks, each unmarked with probability
p/D, the probability not all are present is ≤3p/D after clearing D³. -/
theorem three_mark_failure_bound (D p : Int) (hp : 0≤p) (h : p≤D) :
    D*D*D-(D-p)*(D-p)*(D-p) ≤ 3*p*D*D := by
  have hD : 0≤D := by omega
  have h₁ := Int.mul_nonneg (Int.mul_nonneg hp hp) (show 0≤D-p by omega)
  have h₂ := Int.mul_nonneg (Int.mul_nonneg hp hp) hD
  have e (x : Int) : 3*x=x+x+x := by
    rw [show (3:Int)=1+1+1 from rfl,Int.add_mul,Int.add_mul,Int.one_mul]
  rw [show 3*p*D*D = 3*(D*D*p) by ac_rfl, e]
  simp only [Int.mul_sub,Int.sub_mul,Int.mul_assoc,Int.mul_comm,Int.mul_left_comm] at h₁ h₂ ⊢
  omega

end FlatActivation

#print axioms FlatActivation.exact_walsh_table
#print axioms FlatActivation.flat_vs_minimum
#print axioms FlatActivation.spanning_satisfied_pairs
#print axioms FlatActivation.three_mark_failure_bound
