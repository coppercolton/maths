import Lean

/-! Conditional recovery can change arbitrarily while *every pairwise law*
of (probe,near,far) stays the same. Integer masses use common normalization
4(a+b); the finite table itself is verified, not a Wilson construction. -/
namespace OrbitRecovery

def sign (x : Bool) : Int := if x then -1 else 1

def W (a b : Int) (probe near far : Bool) : Int :=
  if Bool.xor probe (Bool.xor near far) = false then a else b

theorem pair_marginals_identical (a b : Int) :
    (∀ probe near, W a b probe near false+W a b probe near true=a+b) ∧
    (∀ probe far, W a b probe false far+W a b probe true far=a+b) ∧
    (∀ near far, W a b false near far+W a b true near far=a+b) := by
  refine ⟨?_,?_,?_⟩
  all_goals intro x y; cases x <;> cases y <;> simp [W,Bool.xor,Int.add_comm]

def first (a b : Int) (near far : Bool) : Int :=
  W a b false near far-W a b true near far

theorem joint_posterior (a b : Int) (near far : Bool) :
    first a b near far=(a-b)*sign (Bool.xor near far) := by
  cases near <;> cases far <;> simp [first,W,sign,Bool.xor,Int.mul_neg] <;> omega

/-- At either currently observed cut, the hidden probe mean is exactly zero. -/
theorem one_cut_erases (a b : Int) :
    (∀ near, first a b near false+first a b near true=0) ∧
    (∀ far, first a b false far+first a b true far=0) := by
  constructor
  · intro near
    cases near <;> simp [joint_posterior,sign,Bool.xor,Int.mul_neg] <;> omega
  · intro far
    cases far <;> simp [joint_posterior,sign,Bool.xor,Int.mul_neg] <;> omega

/-- Conditional variance numerator under both cuts. Divide by (a+b)^2. -/
theorem joint_loss (a b : Int) (near far : Bool) :
    (a+b)*(a+b)-first a b near far*first a b near far = 4*a*b := by
  have hs : first a b near far*first a b near far=(a-b)*(a-b) := by
    rw [joint_posterior]
    cases near <;> cases far <;> simp [sign,Bool.xor,Int.mul_neg,Int.neg_mul]
  rw [hs]
  have e : 4*a*b = a*b+a*b+a*b+a*b := by
    rw [show 4*a*b=4*(a*b) by ac_rfl]
    calc
      4*(a*b)=(1+1+1+1)*(a*b) := rfl
      _=a*b+a*b+a*b+a*b := by simp only [Int.add_mul,Int.one_mul]
  rw [e]
  simp only [Int.mul_add,Int.add_mul,Int.mul_sub,Int.sub_mul,Int.mul_comm]
  omega

/-- The unequal masses are positive, preserve all pairwise laws, and make
the normalized joint loss arbitrarily small; the balanced masses keep it 1. -/
theorem joint_loss_arbitrarily_small (A : Int) (hA : 0<A) :
    ∃ a b : Int, 0<a ∧ 0<b ∧
      (∀ near far, A*((a+b)*(a+b)-first a b near far*first a b near far)
        < (a+b)*(a+b)) := by
  let a := 4*A+1
  have ha : 0<a := by dsimp [a]; omega
  refine ⟨a,1,ha,by decide,?_⟩
  intro near far
  rw [joint_loss,Int.mul_one]
  have ht : 0<a*(a-4*A) := Int.mul_pos ha (by dsimp [a]; omega)
  rw [Int.mul_sub] at ht
  have he : A*(4*a)=a*(4*A) := by ac_rfl
  rw [he]
  simp only [Int.mul_add,Int.add_mul,Int.mul_one,Int.one_mul]
  omega

end OrbitRecovery

#print axioms OrbitRecovery.pair_marginals_identical
#print axioms OrbitRecovery.joint_posterior
#print axioms OrbitRecovery.one_cut_erases
#print axioms OrbitRecovery.joint_loss
#print axioms OrbitRecovery.joint_loss_arbitrarily_small
