import Lean

/-! A finite periodic trace is not a positive-contraction moment sequence,
even if its underlying transfer is a strictly positive contraction.
The paper interpretation uses a two-eigenmode transfer and a flip. -/
namespace PeriodicTraceHoldout

def momentNumerator (p : Nat) (M n : Nat) : Nat :=
  2^(M-n)*p^n+p^(M-n)*2^n

/-- All denominators are 2^(2m)+1. In a period of 2m, the two coincident
symmetry endpoints equal one but the midpoint is strictly below one. -/
theorem exact_wraparound (m : Nat) (hm : 0<m) :
    momentNumerator 1 (m+m) 0 = momentNumerator 1 (m+m) (m+m) ∧
    momentNumerator 1 (m+m) m < momentNumerator 1 (m+m) (m+m) := by
  have he : m+m-m=m := by omega
  have hx : 1<2^m := by
    cases m with
    | zero => omega
    | succ k =>
      have h := Nat.pow_pos (n:=k) (show 0<2 by decide)
      rw [Nat.pow_succ]
      omega
  simp only [momentNumerator, Nat.one_pow, Nat.pow_zero, Nat.sub_zero, Nat.sub_self,
    he, Nat.mul_one, Nat.one_mul, Nat.pow_add]
  have hz : 0 < (2^m-1)*(2^m-1) := by
    exact Nat.mul_pos (by omega) (by omega)
  have hq := Nat.sub_add_cancel (show 1≤2^m by omega)
  have hr : (2:Nat)^m*(2:Nat)^m+1 =
      (2^m-1)*(2^m-1)+(2^m+2^m) := by
    have hh : (2:Nat)^m*(2:Nat)^m = ((2^m-1)+1)*((2^m-1)+1) := by
      rw [hq]
    rw [hh]
    simp only [Nat.mul_add,Nat.add_mul,Nat.one_mul,Nat.mul_one]
    omega
  omega

/-- A nonconstant 2-time sequence with these wrapped three values cannot
be the diagonal moment of a positive contraction on the whole duration. -/
theorem no_monotone_interpretation (m : Nat) (hm : 0<m) :
    ¬ (∀ i j : Nat, i≤j → j≤m+m →
        momentNumerator 1 (m+m) j ≤ momentNumerator 1 (m+m) i) := by
  intro h
  have hh := h m (m+m) (by omega) (by omega)
  have hs := (exact_wraparound m hm).2
  omega

/-- A two-eigenmode periodic edge insertion which vanishes on the
ground-state tail can give a strictly increasing reflected norm at each
finite period. After multiplying by the common denominator 2^M+1, the
two consecutive norms are 2^(2b+2) and 2^(2b+4), if M≥2b+4. -/
theorem null_norm_increases (M b : Nat) (hM : 2*b+4≤M) :
    0<2^(2*b+2) ∧ 2^(2*b+2)<2^(2*b+4) ∧ 2^(2*b+4)≤2^M+1 := by
  have hpos : 0<2^(2*b+2) := Nat.pow_pos (by decide)
  have he : 2*b+4=(2*b+2)+2 := by omega
  have hh : 2^(2*b+2)<2^(2*b+4) := by
    have e2 : 2^(2*b+4) = 2^(2*b+2)*4 := by
      rw [he, Nat.pow_add (a:=2) (m:=2*b+2) (n:=2)]
    rw [e2]
    omega
  have hu := Nat.pow_le_pow_of_le_right (show 0<2 by decide) hM
  exact ⟨hpos,hh,by omega⟩

private theorem power_superlinear (M : Nat) : M≤2^M := by
  induction M with
  | zero => simp
  | succ k hk =>
    have hp := Nat.pow_pos (n:=k) (show 0<2 by decide)
    rw [Nat.pow_succ]
    omega

/-- At fixed word location b the same norm can be forced below every
fraction 1/A by taking the period large enough, despite its increase under
advancement within each large period. -/
theorem null_norm_vanishes (b A M : Nat) (hM : A+2*b+2 ≤ M) :
    A*2^(2*b+2) < 2^M+1 := by
  have hh := Nat.mul_le_mul_right (2^(2*b+2)) (power_superlinear A)
  have hpow := Nat.pow_le_pow_of_le_right (show 0<2 by decide) hM
  rw [show A+2*b+2 = A+(2*b+2) by omega, Nat.pow_add] at hpow
  omega

end PeriodicTraceHoldout

#print axioms PeriodicTraceHoldout.exact_wraparound
#print axioms PeriodicTraceHoldout.no_monotone_interpretation
#print axioms PeriodicTraceHoldout.null_norm_increases
#print axioms PeriodicTraceHoldout.null_norm_vanishes
