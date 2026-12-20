import Lean

/-! Fixed-width rational transfer exclusion. If a normalized form error for
(1−x)(1/2−x) is at most 1/32, then [11/16,13/16] is forbidden for the
spectrum under an all-vector estimate. We prove the scalar part ONLY. -/
namespace RobustBand

/-- Twice D² times the *negative* of the stencil for x=p/D. -/
def loss (D p : Int) := (D-p)*(p+p-D)

private theorem twoM (x : Int) : 2*x=x+x := by
  rw [show (2:Int)=1+1 from rfl, Int.add_mul, Int.one_mul]
private theorem fourM (x : Int) : 4*x=2*x+2*x := by rw [← Int.add_mul]; rfl
private theorem eightM (x : Int) : 8*x=4*x+4*x := by rw [← Int.add_mul]; rfl
private theorem twelveM (x : Int) : 12*x=8*x+4*x := by rw [← Int.add_mul]; rfl
private theorem sixteenM (x : Int) : 16*x=8*x+8*x := by rw [← Int.add_mul]; rfl
private theorem x32M (x : Int) : 32*x=16*x+16*x := by rw [← Int.add_mul]; rfl
private theorem x64M (x : Int) : 64*x=32*x+32*x := by rw [← Int.add_mul]; rfl
private theorem x128M (x : Int) : 128*x=64*x+64*x := by rw [← Int.add_mul]; rfl

set_option maxRecDepth 16000 in
set_option maxHeartbeats 2000000 in
theorem identity (D p : Int) :
    128*loss D p = 16*(D*D) - (16*p-12*D)*(16*p-12*D) := by
  simp only [loss, x128M, x64M, x32M, sixteenM, twelveM, eightM, fourM, twoM]
  simp only [Int.mul_sub, Int.sub_mul, Int.mul_add, Int.add_mul, Int.mul_comm D p]
  omega

private theorem near_square (D t : Int) (h₁ : -D≤t) (h₂ : t≤D) : t*t≤D*D := by
  have h := Int.mul_nonneg (show 0≤D-t by omega) (show 0≤D+t by omega)
  simp only [Int.sub_mul, Int.mul_add, Int.mul_comm D t] at h
  omega

theorem exclusion (D p : Int) (hD : 0<D)
    (h₁ : 11*D ≤ 16*p) (h₂ : 16*p ≤ 13*D) :
    15*(D*D) ≤ 128*loss D p ∧ D*D < 16*loss D p := by
  have hs := near_square D (16*p-12*D) (by omega) (by omega)
  have hi := identity D p
  have hp := Int.mul_pos hD hD
  omega

end RobustBand

#print axioms RobustBand.identity
#print axioms RobustBand.exclusion
