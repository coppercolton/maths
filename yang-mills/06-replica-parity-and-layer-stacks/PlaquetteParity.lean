import Lean

/-! A finite parity expansion for plaquette replica swaps. This is used only
to analyze local active sets in the finite SU(2) Wilson construction. -/
namespace PlaquetteParity

def parity {α : Type} (s : α → Bool) : List α → Bool
  | [] => false
  | i::is => Bool.xor (s i) (parity s is)

def toggle {α : Type} (s u : α → Bool) : α → Bool := fun i => Bool.xor (s i) (u i)

theorem parity_toggle {α : Type} (s u : α → Bool) (S : List α) :
    parity (toggle s u) S = Bool.xor (parity s S) (parity u S) := by
  induction S with
  | nil => rfl
  | cons i is ih =>
    simp only [parity]
    rw [ih]
    simp only [toggle]
    cases s i <;> cases u i <;> cases parity s is <;> cases parity u is <;> rfl

/-- A given active parity constraint is invariant exactly for toggles
meeting its support in an even number of entries (counting multiplicity). -/
theorem preserves_iff_even {α : Type} (s u : α → Bool) (S : List α) :
    parity (toggle s u) S = parity s S ↔ parity u S = false := by
  rw [parity_toggle]
  cases parity s S <;> cases parity u S <;> decide

/-- All weights depending only on a satisfied/unsatisfied parity row are
unchanged by an even-overlap toggle. No independence of mark supports is
asserted by this lemma. -/
theorem active_factor_invariant {α : Type} (s u : α → Bool)
    (S : List α) (wanted : Bool) (inactive active : Int)
    (hu : parity u S=false) :
    (if parity (toggle s u) S = wanted then active else inactive) =
      (if parity s S = wanted then active else inactive) := by
  rw [(preserves_iff_even s u S).mpr hu]

/-- A toggle whose support contains an entire four-edge plaquette is even. -/
theorem full_plaquette_toggle {α : Type} (i j k l : α) :
    parity (fun _ : α => true) [i,j,k,l]=false := by rfl

end PlaquetteParity

#print axioms PlaquetteParity.parity_toggle
#print axioms PlaquetteParity.preserves_iff_even
#print axioms PlaquetteParity.active_factor_invariant
#print axioms PlaquetteParity.full_plaquette_toggle
