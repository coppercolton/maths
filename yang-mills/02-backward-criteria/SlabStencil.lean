import Lean

/-! Exact finite-spectrum form of the three-time, vacuum-blind slab test.
All transfer factors and the threshold share a denominator N>0. Weights
are nonnegative integers (common denominators can be cleared). All-probe
quantification includes singleton weights at every allowed eigenvalue.
This module has no continuum, gauge theory, or reconstruction hypothesis. -/
namespace SlabStencil

theorem scalar_defect {N p Q : Nat} (hp : p ≤ N) :
    p*(N-p) ≤ Q*(N-p) ↔ p=N ∨ p≤Q := by
  constructor
  · intro h
    by_cases hv : p=N
    · exact Or.inl hv
    · exact Or.inr (Nat.le_of_mul_le_mul_left
        (by simpa only [Nat.mul_comm (N-p)] using h : (N-p)*p ≤ (N-p)*Q)
        (by omega))
  · rintro (rfl | h)
    · simp
    · exact Nat.mul_le_mul_right _ h

theorem expand_defect {N p Q : Nat} (hp : p ≤ N) :
    p*(N-p) ≤ Q*(N-p) ↔ (N+Q)*p ≤ p*p + Q*N := by
  have de := Nat.sub_add_cancel hp
  have h₁ : p*(N-p)+p*p = N*p := by rw [← Nat.mul_add, de, Nat.mul_comm]
  have h₂ : Q*(N-p)+Q*p = Q*N := by rw [← Nat.mul_add, de]
  rw [Nat.add_mul]
  omega

abbrev Probe := List (Nat × Nat) -- (squared spectral weight, transfer numerator)
def mom (L : Probe) (k : Nat) : Nat :=
  match L with
  | [] => 0
  | (w,p)::T => w*p^k + mom T k

def supported (S : List Nat) (L : Probe) : Prop :=
  ∀ w p, (w,p) ∈ L → p ∈ S
def passes (N Q : Nat) (L : Probe) : Prop :=
  (N+Q)*mom L 1 ≤ mom L 2 + (Q*N)*mom L 0

theorem sum_test {N Q : Nat} (L : Probe)
    (h : ∀ w p, (w,p) ∈ L → (N+Q)*p ≤ p*p+Q*N) : passes N Q L := by
  induction L with
  | nil => simp [passes, mom]
  | cons a T ih =>
    rcases a with ⟨w,p⟩
    have hs := Nat.mul_le_mul_left w (h w p (List.Mem.head _))
    have ht := ih (fun a b m => h a b (List.Mem.tail _ m))
    simp only [passes, mom, Nat.pow_one, Nat.pow_zero, Nat.mul_one, Nat.pow_succ, Nat.one_mul,
      Nat.mul_add] at hs ht ⊢
    have hw₁ : (N+Q)*(w*p)=w*((N+Q)*p) := by ac_rfl
    have hw₂ : Q*N*w=w*(Q*N) := by ac_rfl
    rw [hw₁, hw₂]
    omega

/-- The three moments at 0,1,2 suffice only under the universal probe
quantifier. The exact eigenvalue 1 (the whole fixed subspace) is invisible. -/
theorem all_probes_iff (N Q : Nat) (_hN : 0<N) (_hQ : Q<N)
    (S : List Nat) (hS : ∀ p, p ∈ S → p≤N) :
    (∀ L : Probe, supported S L → passes N Q L) ↔
      (∀ p, p ∈ S → p=N ∨ p≤Q) := by
  constructor
  · intro h p hp
    have ha := h [(1,p)] (by
      intro w r hr
      have hx : (w,r)=(1,p) := by simpa using hr
      cases hx
      exact hp)
    apply (scalar_defect (Q:=Q) (hS p hp)).mp
    apply (expand_defect (Q:=Q) (hS p hp)).mpr
    simpa [passes, mom, Nat.pow_succ] using ha
  · intro h L hL
    apply sum_test
    intro w p hm
    have hp := hL w p hm
    exact (expand_defect (Q:=Q) (hS p hp)).mp
      ((scalar_defect (Q:=Q) (hS p hp)).mpr (h p hp))

end SlabStencil

#print axioms SlabStencil.scalar_defect
#print axioms SlabStencil.expand_defect
#print axioms SlabStencil.sum_test
#print axioms SlabStencil.all_probes_iff
