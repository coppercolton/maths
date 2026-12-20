import Lean

/-!
# Exact finite transfer-moment blindness
Pure Lean 4.8.0; no external packages. Run: lean ExactMomentTwins.lean

Spectrum is a finite tree of positive atoms. Addition combines spectra. The
other two constructors multiply all transfer-factor numerators by 2 or all
masses by a positive power of 2. Thus `endpoint` is the actual largest
occupied transfer numerator, not just a norm bound.

For each requested horizon N, the two trees agree in their complete sequence
of moments at times 0,...,N, yet their largest occupied numerators differ
by a factor of 2. Normalize both by the same positive total mass and choose
the same rate denominator 2^(N+2). The maximal transfer factors then equal
1/2 and 1/4, respectively (gaps log 2 and log 4 for a unit transfer interval).
These finite positive measures are abstract examples, not Yang–Mills models.
-/

namespace MomentTwins

inductive Spectrum where
  | atom (w : Nat)
  | add (a b : Spectrum)
  | doubleRate (a : Spectrum)
  | weightByPow (j : Nat) (a : Spectrum)

def moment : Spectrum → Nat → Nat
  | .atom w, j => w^j
  | .add a b, j => moment a j + moment b j
  | .doubleRate a, j => 2^j * moment a j
  | .weightByPow k a, j => 2^k * moment a j

def endpoint : Spectrum → Nat
  | .atom w => w
  | .add a b => max (endpoint a) (endpoint b)
  | .doubleRate a => 2*endpoint a
  | .weightByPow _ a => endpoint a

theorem positive_mass (s : Spectrum) : 0 < moment s 0 := by
  induction s with
  | atom => simp [moment]
  | add a b ha hb => simp only [moment]; omega
  | doubleRate a h => simpa [moment] using h
  | weightByPow n a h => exact Nat.mul_pos (Nat.pow_pos (by decide)) h

/-- Start with δ₂−δ₁. At step k multiply the signed difference, under
multiplicative convolution, by δ₂−2^k δ₁, keeping both sides positive. -/
def twins : Nat → Spectrum × Spectrum
  | 0 => (.atom 2, .atom 1)
  | n+1 =>
    let ab := twins n
    (.add (.doubleRate ab.1) (.weightByPow (n+1) ab.2),
     .add (.doubleRate ab.2) (.weightByPow (n+1) ab.1))

theorem exact_match (N j : Nat) (hj : j ≤ N) :
    moment (twins N).1 j = moment (twins N).2 j := by
  induction N with
  | zero =>
    have : j = 0 := by omega
    simp [this, twins, moment]
  | succ n ih =>
    simp only [twins, moment]
    by_cases hn : j ≤ n
    · rw [ih hn]
    · have he : j = n+1 := by omega
      rw [he, Nat.add_comm]


theorem two_pow_strict {i j : Nat} (h : i < j) : 2^i < 2^j := by
  calc
    2^i < 2^(i+1) := by
      rw [Nat.pow_succ]
      have : 0 < 2^i := Nat.pow_pos (by decide)
      omega
    _ ≤ 2^j := Nat.pow_le_pow_of_le_right (by decide) h

theorem crossed {u v a b : Nat} (uv : v < u) (ba : b < a) :
    u*b+v*a < u*a+v*b := by
  have h : v + (u-v) = u := Nat.add_sub_of_le (Nat.le_of_lt uv)
  have hpos : 0 < u-v := by omega
  have hmul := Nat.mul_lt_mul_of_pos_left ba hpos
  calc
    u*b+v*a = (v*b+v*a)+(u-v)*b := by
      calc
        _ = (v+(u-v))*b+v*a := congrArg (fun t => t*b+v*a) h.symm
        _ = _ := by rw [Nat.add_mul]; ac_rfl
    _ < (v*b+v*a)+(u-v)*a := Nat.add_lt_add_left hmul _
    _ = u*a+v*b := by
      calc
        _ = (v+(u-v))*a + v*b := by rw [Nat.add_mul]; ac_rfl
        _ = _ := congrArg (fun t => t*a+v*b) h

/-- The matching is sharp: every higher moment distinguishes this pair. -/
theorem sharp_after (N j : Nat) (h : N < j) :
    moment (twins N).2 j < moment (twins N).1 j := by
  induction N with
  | zero =>
    simpa [twins, moment] using two_pow_strict h
  | succ n ih =>
    simp only [twins, moment]
    exact crossed (two_pow_strict h) (ih (by omega))

theorem endpoints (N : Nat) :
    endpoint (twins N).1 = 2^(N+1) ∧ endpoint (twins N).2 = 2^N := by
  induction N with
  | zero => decide
  | succ n ih =>
    have h : 2^n ≤ 2^(n+1) :=
      Nat.pow_le_pow_of_le_right (by decide) (Nat.le_succ _)
    have le : 2^n ≤ 2*2^(n+1) := Nat.le_trans h (by omega)
    have e : 2*2^n = 2^(n+1) := by rw [Nat.pow_succ, Nat.mul_comm]
    simp only [twins, endpoint, ih.1, ih.2, Nat.max_eq_left le, e, Nat.max_self]
    exact ⟨by rw [Nat.pow_succ 2 (n+1),Nat.mul_comm], True.intro⟩

/-- With a common positive mass- and rate-normalization, these are two
probability spectra indistinguishable from the first N+1 exact samples. -/
theorem finite_blindness (N : Nat) : ∃ a b : Spectrum,
    0 < moment a 0 ∧
    (∀ j ≤ N, moment a j = moment b j) ∧
    endpoint a = 2^(N+1) ∧ endpoint b = 2^N := by
  exact ⟨(twins N).1, (twins N).2, positive_mass _, exact_match N, endpoints N⟩

end MomentTwins

#print axioms MomentTwins.two_pow_strict
#print axioms MomentTwins.crossed
#print axioms MomentTwins.sharp_after
#print axioms MomentTwins.positive_mass
#print axioms MomentTwins.exact_match
#print axioms MomentTwins.endpoints
#print axioms MomentTwins.finite_blindness

-- Concrete holdout at N=2: same values at 0,1,2; distinct at 3,4.
#eval (List.range 5).map fun j =>
  (j, MomentTwins.moment (MomentTwins.twins 2).1 j,
   MomentTwins.moment (MomentTwins.twins 2).2 j)
#eval (MomentTwins.endpoint (MomentTwins.twins 2).1,
       MomentTwins.endpoint (MomentTwins.twins 2).2)
