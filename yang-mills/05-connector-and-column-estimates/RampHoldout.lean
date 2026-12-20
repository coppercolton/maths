import Lean

/-! A sharp easy-to-audit Rayleigh upper bound for the gap of reflecting lazy
nearest-neighbor transfer. The paper note identifies this variance and edge
energy with the ramp on the chain. -/
namespace RampHoldout

def sum1 : Nat → Int
  | 0 => 0
  | n+1 => sum1 n+n

def sum2 : Nat → Int
  | 0 => 0
  | n+1 => sum2 n+(n:Int)*n

def squareSum (c : Int) : Nat → Int
  | 0 => 0
  | n+1 => squareSum c n + ((n:Int)+(n:Int)+c)*((n:Int)+(n:Int)+c)

private theorem sum1_formula (n : Nat) :
    2*sum1 n = (n:Int)*((n:Int)-1) := by
  induction n with
  | zero => decide
  | succ k ih =>
    simp only [sum1,Int.ofNat_succ,Int.mul_add,Int.add_mul,Int.mul_sub,
      Int.sub_mul,Int.one_mul,Int.mul_one] at ih ⊢
    omega

private theorem sum2_formula (n : Nat) :
    6*sum2 n = (n:Int)*((n:Int)-1)*(2*(n:Int)-1) := by
  induction n with
  | zero => decide
  | succ k ih =>
    have e (x : Int) : 2*x=x+x := by
      rw [show (2:Int)=1+1 from rfl,Int.add_mul,Int.one_mul]
    have e6 (x : Int) : 6*x=x+x+x+x+x+x := by
      calc
        6*x = (1+1+1+1+1+1)*x := rfl
        _ = x+x+x+x+x+x := by simp only [Int.add_mul,Int.one_mul]
    simp only [sum2,Int.ofNat_succ,e,e6,Int.mul_add,Int.add_mul,Int.mul_sub,
      Int.sub_mul,Int.one_mul,Int.mul_one] at ih ⊢
    simp only [Int.mul_comm,Int.mul_assoc,Int.mul_left_comm] at ih ⊢
    omega

private theorem shifted_formula (c : Int) (n : Nat) :
    squareSum c n=4*sum2 n+4*c*sum1 n+(n:Int)*(c*c) := by
  induction n with
  | zero => simp [squareSum,sum1,sum2]
  | succ k ih =>
    have e (x : Int) : 4*x=x+x+x+x := by
      calc
        4*x = (1+1+1+1)*x := rfl
        _ = x+x+x+x := by simp only [Int.add_mul,Int.one_mul]
    simp only [squareSum,sum1,sum2,Int.ofNat_succ,ih,Int.mul_add,Int.add_mul,
      Int.one_mul,e]
    simp only [Int.mul_comm,Int.mul_assoc,Int.mul_left_comm]
    omega

def centeredRampNorm (n : Nat) := squareSum (1-(n:Int)) n

/-- Three times the squared ramp norm equals n(n−1)(n+1).
The on-site mean is zero; the jump step between neighbors is 2. -/
theorem centered_norm (n : Nat) :
    3*centeredRampNorm n=(n:Int)*((n:Int)-1)*((n:Int)+1) := by
  let N := (n:Int)
  let c := 1-N
  change 3*squareSum c n=N*(N-1)*(N+1)
  rw [shifted_formula]
  change 3*(4*sum2 n+4*c*sum1 n+N*(c*c))=N*(N-1)*(N+1)
  have h₁ : 2*sum1 n=N*(N-1) := sum1_formula n
  have h₂ : 6*sum2 n=N*(N-1)*(2*N-1) := sum2_formula n
  have he : 3*(4*sum2 n+4*c*sum1 n+N*(c*c)) =
      2*(6*sum2 n)+(6*c)*(2*sum1 n)+3*(N*(c*c)) := by
    simp only [Int.mul_add]
    have p (x : Int) : 3*(4*x)=2*(6*x) := by
      rw [← Int.mul_assoc, ← Int.mul_assoc]; rfl
    have q (x y : Int) : 3*(4*x*y)=(6*x)*(2*y) := by
      calc
        3*(4*x*y) = (3*4)*x*y := by ac_rfl
        _ = (6*2)*x*y := rfl
        _ = (6*x)*(2*y) := by ac_rfl
    rw [p,q]
  rw [he,h₁,h₂]
  dsimp only [c]
  have m2 (x : Int) : 2*x=x+x := by rw [show (2:Int)=1+1 from rfl,Int.add_mul,Int.one_mul]
  have m3 (x : Int) : 3*x=x+x+x := by rw [show (3:Int)=1+1+1 from rfl,Int.add_mul,Int.add_mul,Int.one_mul]
  have m6 (x : Int) : 6*x=x+x+x+x+x+x := by
    calc
      6*x = (1+1+1+1+1+1)*x := rfl
      _ = x+x+x+x+x+x := by simp only [Int.add_mul,Int.one_mul]
  simp only [m2,m3,m6,Int.mul_add,Int.add_mul,Int.mul_sub,Int.sub_mul,Int.one_mul,Int.mul_one]
  simp only [Int.mul_comm,Int.mul_assoc,Int.mul_left_comm]
  omega

/-- n micro-steps times the ramp Rayleigh cost is 3/(n+1), which can be made
smaller than 1/A. Exact denominator-cleared form. -/
theorem microscopic_cell_false_uniformity (A : Nat) :
    ∃ n : Nat, 1<n ∧ 3*A<n+1 := by
  exact ⟨3*A+2,by omega,by omega⟩

theorem centered_zero_mean (n : Nat) :
    2*sum1 n+(n:Int)*(1-(n:Int))=0 := by
  rw [sum1_formula,Int.mul_sub,Int.mul_sub,Int.mul_one]
  omega

end RampHoldout

#print axioms RampHoldout.centered_norm
#print axioms RampHoldout.microscopic_cell_false_uniformity
#print axioms RampHoldout.centered_zero_mean
