import Lean

/-! Denominator-cleared two-channel certificate for the worst allowed
cross term. Integer coefficients and test vectors; any rational coefficients
and rays can be put in this form. No claim about Wilson dynamics. -/
namespace DefectBlock

def form (a c d x y : Int) : Int :=
  a*x*x + d*y*y - (c*x*y + c*x*y)

private theorem square_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases h : 0≤x
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

private theorem square_pos (x : Int) (h : x≠0) : 0 < x*x := by
  by_cases hz : 0 < x
  · exact Int.mul_pos hz hz
  · exact Int.mul_pos_of_neg_of_neg (by omega) (by omega)

theorem complete (a c d x y : Int) :
    a * form a c d x y =
    (a*x-c*y)*(a*x-c*y) + (a*d-c*c)*(y*y) := by
  simp only [form, Int.mul_sub, Int.sub_mul, Int.mul_add, Int.add_mul]
  simp only [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
  omega

private theorem pivot {a c d : Int} (ha : 0<a) :
    (∀ x y, 0 ≤ form a c d x y) ↔ c*c ≤ a*d := by
  constructor
  · intro h
    have h₁ := Int.mul_nonneg (a:=a) (by omega) (h c a)
    rw [complete, Int.mul_comm a c, Int.sub_self, Int.zero_mul, Int.zero_add] at h₁
    by_cases hh : c*c ≤ a*d
    · exact hh
    · have hf := Int.mul_neg_of_neg_of_pos (show a*d-c*c<0 by omega)
          (Int.mul_pos ha ha)
      omega
  · intro h x y
    have hn := Int.add_nonneg (square_nonneg (a*x-c*y))
      (Int.mul_nonneg (show 0≤a*d-c*c by omega) (square_nonneg y))
    rw [← complete] at hn
    exact Int.le_of_mul_le_mul_left (by simpa using hn : a*0 ≤ a*form a c d x y) ha

theorem exact_certificate (a c d : Int) :
    (∀ x y, 0 ≤ form a c d x y) ↔
    0≤a ∧ 0≤d ∧ c*c≤a*d := by
  constructor
  · intro h
    have ha : 0≤a := by simpa [form] using h 1 0
    have hd : 0≤d := by simpa [form] using h 0 1
    refine ⟨ha, hd, ?_⟩
    by_cases hap : 0<a
    · exact (pivot hap).mp h
    · have ha0 : a=0 := by omega
      subst a
      by_cases hdp : 0<d
      · have h' : ∀ x y, 0≤form d c 0 x y := by
          intro x y
          have e : form d c 0 x y = form 0 c d y x := by
            simp [form, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
          rw [e]
          exact h y x
        simpa using (pivot hdp).mp h'
      · have hd0 : d=0 := by omega
        subst d
        have u := h 1 1
        have v := h 1 (-1)
        simp [form] at u v
        have hc : c=0 := by omega
        simp [hc]
  · rintro ⟨ha, hd, hh⟩
    by_cases hp : 0<a
    · exact (pivot hp).mpr hh
    · have hz : a=0 := by omega
      subst a
      simp at hh
      have hc : c=0 := by
        by_cases z : c=0
        · exact z
        · have t := square_pos c z
          omega
      subst c
      intro x y
      simpa [form, Int.mul_assoc] using Int.mul_nonneg hd (square_nonneg y)

end DefectBlock

#print axioms DefectBlock.complete
#print axioms DefectBlock.exact_certificate
