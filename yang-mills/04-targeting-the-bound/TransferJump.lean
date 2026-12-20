import Lean

/-! Exact finite positive-transfer difference quotients. For a mode x=p/D,
R_n / D^(n+1) = n(1-x) − (1-x^n).
The Ward bridge and its continuum hypotheses are discussed separately. -/
namespace TransferJump

private theorem leftMono {a b c : Int} (h : a≤b) (hc : 0≤c) : c*a≤c*b :=
  Int.mul_le_mul_of_nonneg_left h hc

private theorem rightMono {a b c : Int} (h : a≤b) (hc : 0≤c) : a*c≤b*c := by
  have t := leftMono h hc
  simpa only [Int.mul_comm] using t

private theorem nnPow (x : Int) (h : 0≤x) (n : Nat) : 0≤x^n := by
  induction n with
  | zero => exact (by decide : (0:Int)≤1)
  | succ k ih => rw [Int.pow_succ]; exact Int.mul_nonneg ih h

def gap (D p : Int) (n : Nat) := D^n-p^n
def residual (D p : Int) (n : Nat) := (n:Int)*(D-p)*D^n-D*gap D p n

private theorem gap_step (D p : Int) (n : Nat) :
    gap D p (n+1) = D*gap D p n+(D-p)*p^n := by
  simp only [gap, Int.pow_succ, Int.mul_sub, Int.sub_mul,
    Int.mul_comm (D^n) D, Int.mul_comm (p^n) p]
  omega

private theorem gap_nonneg (D p : Int) (hp : 0≤p) (h : p≤D) (n : Nat) : 0≤gap D p n := by
  have hD : 0≤D := by omega
  have hc : 0≤D-p := by omega
  induction n with
  | zero => change (0:Int)≤1-1; decide
  | succ k ih =>
    rw [gap_step]
    exact Int.add_nonneg (Int.mul_nonneg hD ih) (Int.mul_nonneg hc (nnPow p hp k))

private theorem residual_step (D p : Int) (n : Nat) :
    residual D p (n+1) = D*residual D p n + D*(D-p)*gap D p n := by
  simp only [residual, gap_step, Int.ofNat_succ, Int.pow_succ,
    Int.add_mul, Int.one_mul, Int.mul_add, Int.mul_sub, Int.sub_mul]
  simp only [gap, Int.mul_add, Int.mul_sub, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
  omega

private theorem residual_nonneg (D p : Int) (hp : 0≤p) (h : p≤D) (n : Nat) :
    0≤residual D p n := by
  have hD : 0≤D := by omega
  have hc : 0≤D-p := by omega
  induction n with
  | zero => change (0:Int)≤0*(D-p)*1-D*(1-1); simp
  | succ k ih =>
    rw [residual_step]
    exact Int.add_nonneg (Int.mul_nonneg hD ih)
      (Int.mul_nonneg (Int.mul_nonneg hD hc) (gap_nonneg D p hp h k))

/-- The first and second order bounds on the forward semigroup difference.
The denominators are D^(n+1) on R and D² on (1−x)². -/
theorem second_order (D p : Int) (hp : 0≤p) (h : p≤D) (n : Nat) :
    0≤residual D p n ∧
    2*D*residual D p n ≤ (n:Int)*((n:Int)-1)*(D-p)*(D-p)*D^n := by
  have hD : 0≤D := by omega
  have hc : 0≤D-p := by omega
  constructor
  · exact residual_nonneg D p hp h n
  · induction n with
    | zero => change 2*D*(0*(D-p)*1-D*(1-1))≤0*(((0:Int)-1))*(D-p)*(D-p)*1; simp
    | succ n ih =>
      let c := D-p
      let N := (n:Int)
      have hgap := residual_nonneg D p hp h n
      change 0≤N*c*D^n-D*gap D p n at hgap
      have hg : D*gap D p n ≤ N*c*D^n := by omega
      have hA := leftMono ih hD
      have hB := leftMono hg (Int.mul_nonneg (show (0:Int)≤2 by decide) (Int.mul_nonneg hD hc))
      rw [residual_step]
      change 2*D*(D*residual D p n+D*c*gap D p n) ≤ (N+1)*(N+1-1)*c*c*D^(n+1)
      rw [show N+1-1=N by omega, Int.pow_succ, Int.mul_add]
      have ea : 2*D*(D*residual D p n) = D*(2*D*residual D p n) := by ac_rfl
      have eb : 2*D*(D*c*gap D p n) = (2*(D*c))*(D*gap D p n) := by ac_rfl
      simp only [ea, eb]
      have hC : (N+1)*N*c*c*(D^n*D) =
          D*(N*(N-1)*c*c*D^n)+(2*(D*c))*(N*c*D^n) := by
        rw [show (2:Int)=1+1 from rfl]
        simp only [Int.mul_add, Int.add_mul, Int.mul_sub, Int.sub_mul, Int.one_mul,
          Int.mul_one, Int.mul_comm, Int.mul_assoc, Int.mul_left_comm]
        omega
      rw [hC]
      exact Int.add_le_add hA hB

def geom (D p : Int) : Nat → Int
  | 0 => 1
  | n+1 => D*geom D p n + p^(n+1)

private theorem telescopes (D p : Int) (m : Nat) :
    (D-p)*geom D p m = gap D p (m+1) := by
  induction m with
  | zero => simp [geom,gap,Int.pow_succ,Int.pow_zero]
  | succ n ih =>
    rw [geom,gap_step,Int.mul_add]
    have e : (D-p)*(D*geom D p n) = D*((D-p)*geom D p n) := by ac_rfl
    rw [e,ih]

private theorem geom_lower (D p : Int) (hp : 0≤p) (h : p≤D) (m : Nat) :
    ((m:Int)+1)*p^m ≤ geom D p m := by
  induction m with
  | zero => change (1:Int)≤1; decide
  | succ n ih =>
    have ha := rightMono ih hp
    have hgn := Int.le_trans (Int.mul_nonneg (show 0≤(n:Int)+1 by omega) (nnPow p hp n)) ih
    have hb := leftMono h hgn
    have hc := Int.le_trans ha (by simpa only [Int.mul_comm] using hb)
    rw [geom,Int.ofNat_succ,Int.add_mul,Int.one_mul]
    apply Int.add_le_add_right _ _
    rw [Int.pow_succ, ← Int.mul_assoc]
    exact hc

/-- Equivalent to (m+1)(1−x)x^m≤1. This gives an unconditional
uniform second-moment bound after shifting an earlier vector forward. -/
theorem advanced_moment (D p : Int) (hp : 0≤p) (h : p≤D) (m : Nat) :
    (D-p)*(((m:Int)+1)*p^m) ≤ D^(m+1) := by
  have hl := leftMono (geom_lower D p hp h m) (show 0≤D-p by omega)
  rw [telescopes] at hl
  have hn := nnPow p hp (m+1)
  simp only [gap] at hl
  omega

end TransferJump

#print axioms TransferJump.second_order
#print axioms TransferJump.advanced_moment
