import Lean

/-! Finite convexity bridge for signed periodic transfer ratios: ratios
need not lie below one; only nonnegative geometric weights are needed. -/
namespace PeriodicSecant

def slope (C : Nat → Int) (i : Nat) := C (i+1)-C i

private theorem square (x : Int) : 0≤x*x := by
  by_cases h : 0≤x
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

private theorem nonneg_power (x : Int) (h : 0≤x) (n : Nat) : 0≤x^n := by
  induction n with
  | zero => exact (by decide : (0:Int)≤1)
  | succ k hk => rw [Int.pow_succ]; exact Int.mul_nonneg hk h

/-- Second difference for x=p/D, after multiplication by D^(j+2).
There is deliberately no p≤D assumption. -/
theorem signed_ratio_convex (D p : Int) (hp : 0≤p) (j : Nat) :
    0 ≤ p^(j+2) - (D*p^(j+1)+D*p^(j+1)) + D*D*p^j := by
  have h : p^(j+2) - (D*p^(j+1)+D*p^(j+1)) + D*D*p^j = p^j*((p-D)*(p-D)) := by
    simp only [Int.pow_succ, Int.mul_sub, Int.sub_mul, Int.mul_add, Int.add_mul]
    simp only [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
    omega
  rw [h]
  exact Int.mul_nonneg (nonneg_power p hp j) (square (p-D))

private theorem sum_lower (C : Nat→Int) (b n : Nat) (v : Int)
    (h : ∀ i<n, v≤slope C (b+i)) :
    (n:Int)*v≤C (b+n)-C b := by
  induction n with
  | zero => simp
  | succ n ih =>
    have ha := ih (fun i hi => h i (by omega))
    have hb := h n (by omega)
    simp only [Int.ofNat_succ, Int.add_mul, Int.one_mul]
    change (n:Int)*v+v ≤ C (b+n+1)-C b
    unfold slope at hb
    omega

private theorem sum_upper (C : Nat→Int) (b n : Nat) (v : Int)
    (h : ∀ i<n, slope C (b+i)≤v) :
    C (b+n)-C b≤(n:Int)*v := by
  induction n with
  | zero => simp
  | succ n ih =>
    have ha := ih (fun i hi => h i (by omega))
    have hb := h n (by omega)
    simp only [Int.ofNat_succ, Int.add_mul, Int.one_mul]
    change C (b+n+1)-C b≤(n:Int)*v+v
    unfold slope at hb
    omega

/-- Set center b+n and compare the forward difference to both coarse
secants with n steps. Multiplying by n clears both denominators. -/
theorem two_sided (C : Nat→Int) (b n : Nat)
    (h : ∀ i j, b≤i → i≤j → j≤b+n+n → slope C i≤slope C j) :
    C (b+n)-C b ≤ (n:Int)*slope C (b+n) ∧
    (n:Int)*slope C (b+n) ≤ C (b+n+n)-C (b+n) := by
  constructor
  · exact sum_upper C b n _ (fun i hi => h (b+i) (b+n) (by omega) (by omega) (by omega))
  · exact sum_lower C (b+n) n _ (fun i hi => h (b+n) (b+n+i) (by omega) (by omega) (by omega))

end PeriodicSecant

#print axioms PeriodicSecant.signed_ratio_convex
#print axioms PeriodicSecant.two_sided
