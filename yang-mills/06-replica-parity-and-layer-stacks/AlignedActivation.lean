import Lean

/-! Rational coordinates for increasingly aligned, exactly flat commuting
SU(2) plaquette data. The natural parameter n gives sinθ=2n/(n²+1),
cosθ=(n²−1)/(n²+1); the gauge-field model is discussed in the paper note. -/
namespace AlignedActivation

def D (n : Int) := n*n+1
def S (n : Int) := n+n
def C (n : Int) := n*n-1

private theorem lmono {a b c : Int} (h : a≤b) (hc : 0≤c) : c*a≤c*b :=
  Int.mul_le_mul_of_nonneg_left h hc

private theorem rmono {a b c : Int} (h : a≤b) (hc : 0≤c) : a*c≤b*c := by
  have t := lmono h hc
  simpa only [Int.mul_comm] using t

theorem exactly_unit (n : Int) : S n*S n+C n*C n=D n*D n := by
  simp only [S,C,D,Int.mul_add,Int.add_mul,Int.mul_sub,Int.sub_mul,Int.one_mul,Int.mul_one]
  omega

/-- For n≥2, cosθ≥1/2 and sinθ≥1/n. -/
theorem angle_lower (n : Int) (h : 2≤n) :
    0<D n ∧ 0≤S n ∧ 0≤C n ∧ D n≤C n+C n ∧ D n≤n*S n := by
  have hn : 0≤n := by omega
  have h₁ := lmono h hn
  have e₁ : n*2=n+n := by rw [show (2:Int)=1+1 from rfl,Int.mul_add,Int.mul_one]
  rw [e₁] at h₁
  simp only [D,S,C,Int.mul_add]
  omega

/-- For β=n⁴ the positive exponent 4β cos²θ sin²θ is at least n². -/
theorem mark_exponent (n : Int) (h : 2≤n) :
    n*n*(D n*D n)*(D n*D n) ≤
      4*(n*n)*(n*n)*(S n*S n)*(C n*C n) := by
  obtain ⟨hd,hs,hc,ha,hb⟩ := angle_lower n h
  have hn : 0≤n := by omega
  have hda : 0≤D n := by omega
  have hca : 0≤C n+C n := by omega
  have hsa := Int.mul_nonneg hn hs
  have ha2 := Int.le_trans (rmono ha hda) (lmono ha hca)
  have hb2 := Int.le_trans (rmono hb hda) (lmono hb hsa)
  have hp := Int.le_trans (rmono ha2 (Int.mul_nonneg hda hda))
    (lmono hb2 (Int.mul_nonneg hca hca))
  have ho := lmono hp (Int.mul_nonneg hn hn)
  have hcc : (C n+C n)*(C n+C n)=4*(C n*C n) := by
    simp only [Int.add_mul,Int.mul_add]
    omega
  rw [hcc] at ho
  have he : n*n*(4*(C n*C n)*(n*S n*(n*S n))) =
      4*(n*n)*(n*n)*(S n*S n)*(C n*C n) := by ac_rfl
  rw [← he]
  simpa only [Int.mul_assoc] using ho

end AlignedActivation

#print axioms AlignedActivation.exactly_unit
#print axioms AlignedActivation.angle_lower
#print axioms AlignedActivation.mark_exponent
