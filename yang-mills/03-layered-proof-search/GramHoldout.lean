import Lean

/-! A vanishing raw-coordinate error can be order one relative to a
nearly singular physical Gram form. Integer form uses denominator n. -/
namespace GramHoldout

def gram (n x y : Int) := n*(x*x+y*y)+(n-1)*(x*y+x*y)
def tail (x y : Int) := -(x*y+x*y)

private theorem sq (x : Int) : 0≤x*x := by
  by_cases hx : 0≤x
  · exact Int.mul_nonneg hx hx
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

theorem gram_positive (n x y : Int) (hn : 0<n) :
    0≤gram n x y := by
  have he : gram n x y = x*x+y*y + (n-1)*((x+y)*(x+y)) := by
    simp only [gram, Int.mul_add, Int.add_mul, Int.sub_mul, Int.one_mul, Int.mul_comm y x]
    omega
  rw [he]
  exact Int.add_nonneg (Int.add_nonneg (sq x) (sq y))
    (Int.mul_nonneg (show 0≤n-1 by omega) (sq (x+y)))

/-- Single coordinates have exactly zero tail. On the difference ray the
Gram and tail forms are both 2/n after undoing denominator clearing. -/
theorem equal_on_difference (n : Int) :
    tail 1 0=0 ∧ tail 0 1=0 ∧ gram n 1 (-1)=2 ∧ tail 1 (-1)=2 := by
  simp [gram,tail, Int.sub_mul, Int.mul_neg]
  omega

/-- Raw row budget 1/n can go below every positive rational threshold without
making the physical-Gram normalized error any smaller than one. -/
theorem arbitrarily_small_raw (a b : Int) (ha : 0<a) (hb : 0<b) :
    ∃ n : Int, 0<n ∧ b<a*n ∧ gram n 1 (-1)=tail 1 (-1) := by
  have h := Int.mul_le_mul_of_nonneg_left (show 1≤a by omega) (show 0≤b+1 by omega)
  rw [Int.mul_one,Int.mul_comm (b+1) a] at h
  refine ⟨b+1, by omega, by omega, ?_⟩
  obtain ⟨_,_,hg,he⟩ := equal_on_difference (b+1)
  omega

end GramHoldout

#print axioms GramHoldout.gram_positive
#print axioms GramHoldout.equal_on_difference
#print axioms GramHoldout.arbitrarily_small_raw
