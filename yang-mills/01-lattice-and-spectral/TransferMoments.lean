import Lean

/-!
# Positive transfer moments: support, finite-time and cutoff tests

Self-contained: Lean 4.8.0, bundled Lean library only. Run: lean TransferMoments.lean
This file does not construct a quantum field theory. It formalizes the arithmetic
used after positivity and a moment estimate have been obtained. For the finite
spectra below, take a common denominator A>0 for all masses and C, and B>0 for
all transfer factors and q. Multiplying the nth moment bound by A*B^n yields
exactly the natural-number inequalities below. An extra nonnegative integer C
can be fixed or existential; in the reverse implication C is the total mass.

The finite-time false positive and vanishing-overlap countermodel explain why
finite checks do not replace an all-time bound, and why uniform cutoff gaps
are sufficient in the appropriate construction, not necessary in general.
No assertion about 4D Yang--Mills, OS reconstruction, or a number for its gap
is encoded as a hypothesis or conclusion.
-/


namespace TransferMoment

/-- Lower bound for the larger rational power after clearing denominators. -/
theorem bernoulli_numerator (w q : Nat) (h : q < w) (n : Nat) :
    (q+n)*q^n ≤ q*w^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hstep : (q+n+1)*q ≤ (q+n)*w := by
      calc
        (q+n+1)*q = (q+n)*q+q := by rw [Nat.add_mul, Nat.one_mul]
        _ ≤ (q+n)*q+(q+n) := by omega
        _ = (q+n)*(q+1) := by rw [Nat.mul_add, Nat.mul_one]
        _ ≤ (q+n)*w := Nat.mul_le_mul_left _ h
    calc
      (q+(n+1))*q^(n+1) = ((q+n+1)*q)*q^n := by
        rw [Nat.pow_succ]; ac_rfl
      _ ≤ ((q+n)*w)*q^n := Nat.mul_le_mul_right _ hstep
      _ = ((q+n)*q^n)*w := by ac_rfl
      _ ≤ (q*w^n)*w := Nat.mul_le_mul_right _ ih
      _ = q*w^(n+1) := by rw [Nat.pow_succ, Nat.mul_assoc]

/-- Positive weight at a strictly larger transfer factor eventually violates the bound. -/
theorem violation (p C w q n : Nat) (hp : 0 < p) (hq : 0 < q)
    (h : q < w) (hn : C*q ≤ n) : C*q^n < p*w^n := by
  have hx : C*q < q+n := by omega
  have ht := Nat.lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right hx (Nat.pow_pos hq))
    (bernoulli_numerator w q h n)
  have hy : q*(C*q^n) < q*w^n := by
    calc
      q*(C*q^n) = (C*q)*q^n := by ac_rfl
      _ < _ := ht
  have hz : w^n ≤ p*w^n := by simpa using Nat.mul_le_mul_right (w^n) hp
  exact Nat.lt_of_lt_of_le (Nat.lt_of_mul_lt_mul_left hy) hz

/-- All-time dominance eliminates any strictly larger transfer factor. -/
theorem zero_weight (p C w q : Nat) (h : q < w)
    (bound : ∀ n : Nat, p*w^n ≤ C*q^n) : p = 0 := by
  by_cases hp : p = 0
  · exact hp
  · have pp := Nat.pos_of_ne_zero hp
    by_cases hz : q = 0
    · subst q
      have z := bound 1
      have zw : p*w ≤ 0 := by simpa only [Nat.pow_one, Nat.mul_zero] using z
      exact False.elim ((Nat.not_lt_of_ge zw) (Nat.mul_pos pp h))
    · have v := violation p C w q (C*q) pp (Nat.pos_of_ne_zero hz) h (Nat.le_refl _)
      exact False.elim ((Nat.not_lt_of_ge (bound _)) v)


/-- A finite list of (weight numerator, transfer-factor numerator). -/
abbrev Spectrum := List (Nat × Nat)

def moment (xs : Spectrum) (n : Nat) : Nat :=
  match xs with
  | [] => 0
  | (p,w)::rest => p*w^n + moment rest n

theorem atom_le_moment (xs : Spectrum) {p w : Nat} (mem : (p,w) ∈ xs) (n : Nat) :
    p*w^n ≤ moment xs n := by
  induction xs with
  | nil => cases mem
  | cons a xs ih =>
    rcases a with ⟨a,b⟩
    cases mem with
    | head => exact Nat.le_add_right _ _
    | tail _ ht =>
      exact Nat.le_trans (ih ht) (Nat.le_add_left _ _)

theorem support_of_bound (xs : Spectrum) (q C : Nat)
    (hb : ∀ n : Nat, moment xs n ≤ C*q^n)
    {p w : Nat} (hm : (p,w) ∈ xs) (hw : q < w) : p = 0 :=
  zero_weight p C w q hw (fun n => Nat.le_trans (atom_le_moment xs hm n) (hb n))

theorem bound_of_support (xs : Spectrum) (q : Nat)
    (hs : ∀ p w, (p,w) ∈ xs → q < w → p = 0) (n : Nat) :
    moment xs n ≤ moment xs 0 * q^n := by
  induction xs with
  | nil => simp [moment]
  | cons a xs ih =>
    rcases a with ⟨p,w⟩
    have ha : p*w^n ≤ p*q^n := by
      by_cases hw : w ≤ q
      · exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_of_le_left hw n)
      · have z := hs p w (List.Mem.head _) (by omega)
        simp [z]
    have ht := ih (fun a b hab => hs a b (List.Mem.tail _ hab))
    simp only [moment, Nat.pow_zero, Nat.mul_one, Nat.add_mul]
    exact Nat.add_le_add ha ht

/-- Finite positive rational spectra obey the all-time moment bound precisely
when every atom above the threshold has zero weight. -/
theorem finite_support_iff (xs : Spectrum) (q : Nat) :
    (∃ C : Nat, ∀ n : Nat, moment xs n ≤ C*q^n) ↔
    (∀ p w, (p,w) ∈ xs → q < w → p = 0) := by
  constructor
  · rintro ⟨C,hC⟩ p w hm hw
    exact support_of_bound xs q C hC hm hw
  · intro hs
    exact ⟨moment xs 0, bound_of_support xs q hs⟩

/-- For every finite horizon a genuinely present, slower mode passes all
tests up to N, with a strict violation at N+1. Use common denominator 4 for
the rates 2/4 and 1/4 and 2^N for the weights (p=2^-N, C=1). -/
theorem finite_window_false_positive (N : Nat) :
    (∀ n ≤ N, 1*2^n ≤ (2^N)*1^n) ∧
    (2^N)*1^(N+1) < 1*2^(N+1) := by
  constructor
  · intro n hn
    simpa using Nat.pow_le_pow_of_le_right (by decide : 0 < 2) hn
  · simp only [Nat.one_pow, Nat.mul_one, Nat.one_mul, Nat.pow_succ]
    have hp : 0 < 2^N := Nat.pow_pos (by decide)
    omega

/-- Equality of the two rates cannot force the weight to vanish. -/
theorem threshold_atom_allowed (q : Nat) :
    0 < (1:Nat) ∧ ∀ n : Nat, 1*q^n ≤ 1*q^n := by
  exact ⟨by decide, fun _ => Nat.le_refl _⟩

/-- At cutoff k, use rate denominator D=2(k+2), fast numerator Q=k+2
and slow numerator W=D-1. The weights are (D-1)/D and 1/D. -/
def halfDen (k : Nat) : Nat := k+2
def den (k : Nat) : Nat := 2 * halfDen k
def slow (k : Nat) : Nat := den k - 1

/-- Multiplying the moments by D·D^n, the excess over the fast atom lies
between 0 and D^n. Hence the unscaled excess is at most 1/D for ALL n. -/
theorem cutoff_uniform_moment_error (k n : Nat) :
    let Q := halfDen k
    let D := den k
    let W := slow k
    D*Q^n ≤ (D-1)*Q^n + W^n ∧
    (D-1)*Q^n + W^n ≤ D*Q^n + D^n := by
  dsimp only
  have he : den k - 1 + 1 = den k := by simp [den, halfDen]; omega
  have hQ : halfDen k ≤ slow k := by simp [den, slow, halfDen]; omega
  have hW : slow k ≤ den k := Nat.sub_le _ _
  have hbase : den k * (halfDen k)^n = (den k-1)*(halfDen k)^n+(halfDen k)^n := by
    conv => lhs; lhs; rw [← he]
    rw [Nat.add_mul, Nat.one_mul]
  constructor
  · rw [hbase]
    exact Nat.add_le_add_left (Nat.pow_le_pow_of_le_left hQ n) _
  · exact Nat.add_le_add (Nat.mul_le_mul_right _ (Nat.sub_le _ _))
      (Nat.pow_le_pow_of_le_left hW n)

/-- The slow transfer eigenvalue W/D exceeds *every* fixed threshold a/b<1
at some cutoff. This is compatible with all moments above converging to 2^-n. -/
theorem no_uniform_cutoff_rate (a b : Nat) (hab : a < b) :
    ∃ k : Nat, a * den k < b * slow k := by
  refine ⟨b, ?_⟩
  have hDb' : b ≤ slow b := by simp [den, slow, halfDen]; omega
  have hz : a < slow b := Nat.lt_of_lt_of_le hab hDb'
  have e : den b = slow b + 1 := by simp [slow, den, halfDen]; omega
  calc
    a*den b = a*slow b+a := by
      calc
        a*den b = a*(slow b+1) := congrArg (fun y => a*y) e
        _ = a*slow b+a := by rw [Nat.mul_add, Nat.mul_one]
    _ < a*slow b+slow b := Nat.add_lt_add_left hz _
    _ = (a+1)*slow b := by rw [Nat.add_mul, Nat.one_mul]
    _ ≤ b*slow b := Nat.mul_le_mul_right _ hab

end TransferMoment

#print axioms TransferMoment.bernoulli_numerator
#print axioms TransferMoment.violation
#print axioms TransferMoment.zero_weight
#print axioms TransferMoment.atom_le_moment
#print axioms TransferMoment.support_of_bound
#print axioms TransferMoment.bound_of_support
#print axioms TransferMoment.finite_support_iff
#print axioms TransferMoment.finite_window_false_positive
#print axioms TransferMoment.threshold_atom_allowed
#print axioms TransferMoment.cutoff_uniform_moment_error
#print axioms TransferMoment.no_uniform_cutoff_rate
