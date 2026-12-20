import Lean

/-! The two cut observations are conditionally independent given a latent
orbit bit. Swapping their two response coefficients preserves their entire
joint law but reverses their relative recovery on the orbit-only probe. -/
namespace CutDirection

def s (v : Bool) : Int := if v then -1 else 1

def W (D A B : Int) (v L R : Bool) : Int :=
  (D+A*(s v*s L))*(D+B*(s v*s R))

def cutMass (D A B : Int) (L R : Bool) : Int :=
  W D A B false L R+W D A B true L R

def leftMass (D A B : Int) (v L : Bool) : Int :=
  W D A B v L false+W D A B v L true

def rightMass (D A B : Int) (v R : Bool) : Int :=
  W D A B v false R+W D A B v true R

theorem complete_cut_law (D A B : Int) (L R : Bool) :
    cutMass D A B L R=D*D+D*D+A*B*(s L*s R)+A*B*(s L*s R) := by
  simp only [cutMass,W, s, Bool.false_eq_true, if_false, if_true,
    Int.neg_mul,Int.mul_neg,Int.mul_one,Int.one_mul,Int.neg_neg,
    Int.add_mul,Int.mul_add]
  simp only [Int.mul_comm,Int.mul_assoc,Int.mul_left_comm]
  omega

theorem swap_invisible_on_both_cuts (D A B : Int) (L R : Bool) :
    cutMass D A B L R=cutMass D B A L R := by
  rw [complete_cut_law,complete_cut_law,Int.mul_comm A B]

theorem left_joint_table (D A B : Int) (v L : Bool) :
    leftMass D A B v L = (D+D)*(D+A*(s v*s L)) := by
  simp only [leftMass,W,s,Bool.false_eq_true,if_false,if_true,
    Int.mul_one,Int.one_mul,Int.mul_neg,Int.neg_mul,Int.neg_neg,
    Int.mul_add,Int.add_mul]
  simp only [Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]
  omega

theorem right_joint_table (D A B : Int) (v R : Bool) :
    rightMass D A B v R = (D+D)*(D+B*(s v*s R)) := by
  simp only [rightMass,W,s,Bool.false_eq_true,if_false,if_true,
    Int.mul_one,Int.one_mul,Int.mul_neg,Int.neg_mul,Int.neg_neg,
    Int.mul_add,Int.add_mul]
  simp only [Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]
  omega

/-- Conditional posterior mean of orbit sign given left is s(L)*A/D.
The exact rational identity is represented by first moment times D
equaling mass times s(L)*A, so no division or rounding is involved. -/
theorem left_posterior (D A B : Int) (L : Bool) :
    D*(leftMass D A B false L-leftMass D A B true L) =
      A*s L*(leftMass D A B false L+leftMass D A B true L) := by
  simp only [left_joint_table,s,Bool.false_eq_true,if_false,if_true,
    Int.mul_one,Int.one_mul,Int.mul_neg,Int.neg_mul,Int.neg_neg,
    Int.mul_sub,Int.sub_mul,Int.mul_add,Int.add_mul]
  simp only [Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]
  omega

theorem right_posterior (D A B : Int) (R : Bool) :
    D*(rightMass D A B false R-rightMass D A B true R) =
      B*s R*(rightMass D A B false R+rightMass D A B true R) := by
  simp only [right_joint_table,s,Bool.false_eq_true,if_false,if_true,
    Int.mul_one,Int.one_mul,Int.mul_neg,Int.neg_mul,Int.neg_neg,
    Int.mul_sub,Int.sub_mul,Int.mul_add,Int.add_mul]
  simp only [Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]
  omega

theorem two_positive_models_opposite (n : Int) (hn : 1<n) :
    (∀ v L R, 0<W (n+1) n 1 v L R ∧ 0<W (n+1) 1 n v L R) ∧
    (∀ L R, cutMass (n+1) n 1 L R=cutMass (n+1) 1 n L R) ∧
    1<n*n := by
  refine ⟨?_, fun L R => swap_invisible_on_both_cuts (n+1) n 1 L R, ?_⟩
  · intro v L R
    cases v <;> cases L <;> cases R <;>
      simp only [W,s,if_true,if_false,Bool.false_eq_true,
        Int.mul_one,Int.one_mul,Int.mul_neg,Int.neg_mul,Int.neg_neg] <;>
      exact ⟨Int.mul_pos (by omega) (by omega),Int.mul_pos (by omega) (by omega)⟩
  · have hp := Int.mul_lt_mul_of_pos_left hn (show 0<n by omega)
    rw [Int.mul_one] at hp
    omega

end CutDirection

#print axioms CutDirection.complete_cut_law
#print axioms CutDirection.swap_invisible_on_both_cuts
#print axioms CutDirection.left_joint_table
#print axioms CutDirection.right_joint_table
#print axioms CutDirection.left_posterior
#print axioms CutDirection.right_posterior
#print axioms CutDirection.two_positive_models_opposite
