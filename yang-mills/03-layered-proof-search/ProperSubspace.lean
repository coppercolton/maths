import Lean

/-! A rank-one defect whose EVERY proper coordinate restriction passes.
All coefficients are integer scaled. Lean verifies finite vector arithmetic;
the strictly positive stochastic model and its link to the stencil are in the
companion note, not part of this formal development. -/
namespace ProperSubspace

def s1 : List Int → Int
  | [] => 0
  | x::xs => x+s1 xs

def s2 : List Int → Int
  | [] => 0
  | x::xs => x*x+s2 xs

def distance (x : Int) : List Int → Int
  | [] => 0
  | y::ys => (x-y)*(x-y)+distance x ys

private theorem sq (x : Int) : 0≤x*x := by
  by_cases h : 0≤x
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

private theorem distance_nonneg (x : Int) (xs : List Int) : 0≤distance x xs := by
  induction xs with
  | nil => simp [distance]
  | cons y ys ih => exact Int.add_nonneg (sq (x-y)) ih

private theorem second_nonneg (xs : List Int) : 0≤s2 xs := by
  induction xs with
  | nil => simp [s2]
  | cons y ys ih => exact Int.add_nonneg (sq y) ih

private theorem distance_expansion (x : Int) (xs : List Int) :
    distance x xs = (xs.length:Int)*(x*x) - (x*s1 xs+x*s1 xs)+s2 xs := by
  induction xs with
  | nil => simp [distance, s1, s2]
  | cons y ys ih =>
    simp only [distance, s1, s2, List.length_cons, Int.ofNat_succ, ih,
      Int.mul_add, Int.add_mul, Int.mul_sub, Int.sub_mul, Int.one_mul, Int.mul_comm y x]
    omega

/-- List version of Cauchy–Schwarz with all-ones testing ray. -/
theorem ones_cauchy (xs : List Int) : s1 xs*s1 xs ≤ (xs.length:Int)*s2 xs := by
  induction xs with
  | nil => simp [s1,s2]
  | cons x xs ih =>
    have hx := distance_nonneg x xs
    rw [distance_expansion] at hx
    simp only [s1, s2, List.length_cons, Int.ofNat_succ, Int.mul_add, Int.add_mul,
      Int.one_mul]
    have hh := Int.mul_comm (s1 xs) x
    omega

def defect (A B n : Int) (xs : List Int) : Int :=
  A*n*s2 xs - (A+B)*(s1 xs*s1 xs)

/-- Exact margin bound after discarding zero coordinates. Equality is reached
when every entry on the retained coordinates is the same. -/
theorem at_most_k (A B n : Int) (xs : List Int) (hA : 0≤A+B) :
    (A*n-(A+B)*(xs.length:Int))*s2 xs ≤ defect A B n xs := by
  have hl := Int.mul_le_mul_of_nonneg_left (ones_cauchy xs) hA
  simp only [defect, Int.sub_mul, Int.mul_assoc] at hl ⊢
  omega

private theorem replicate_sums (k : Nat) :
    s1 (List.replicate k (1:Int))=k ∧ s2 (List.replicate k (1:Int))=k := by
  induction k with
  | zero => simp [List.replicate,s1,s2]
  | succ n ih =>
    rcases ih with ⟨h₁,h₂⟩
    simp [List.replicate,s1,s2,h₁,h₂, Int.add_comm]

theorem sharp_on_flat_vector (A B n : Int) (k : Nat) :
    defect A B n (List.replicate k 1) = (A*n-(A+B)*(k:Int))*(k:Int) := by
  obtain ⟨h₁,h₂⟩ := replicate_sums k
  simp only [defect, h₁, h₂, Int.sub_mul, Int.mul_assoc]

def denom (n : Int) := 4*(n*n)
def good (D : Int) := 3*(D*D)
def bad (D : Int) := 8*(D-2)

private theorem monotone (a b : Int) (h : a≤b) (c : Int) (hc : 0≤c) :
    a*c≤b*c := by
  have h' := Int.mul_le_mul_of_nonneg_left h hc
  simpa only [Int.mul_comm] using h'

private theorem margin (n k : Int) (hn : 1≤n) (hk : k+1≤n) :
    let D := denom n
    D*D ≤ good D*n - (good D+bad D)*k := by
  let D := denom n
  change D*D ≤ good D*n - (good D+bad D)*k
  have hnn := Int.mul_le_mul_of_nonneg_left (show 1≤n by omega) (show 0≤n by omega)
  simp only [Int.mul_one] at hnn
  have h4 : 4*n≤D := by
    exact Int.mul_le_mul_of_nonneg_left hnn (by decide)
  have hD : 4≤D := by omega
  have hDA : 0≤good D := by dsimp [good]; exact Int.mul_nonneg (by decide) (sq D)
  have hDB : 0≤bad D := by dsimp [bad]; exact Int.mul_nonneg (by decide) (by omega)
  have hkn := Int.mul_le_mul_of_nonneg_left (show k≤n by omega) hDB
  have hA := Int.mul_le_mul_of_nonneg_left hk hDA
  rw [Int.mul_add, Int.mul_one] at hA
  have hfour := monotone (4*n) D h4 D (by omega)
  have hb := monotone (bad D) (8*D) (by dsimp [bad]; omega) n (by omega)
  have hc : 8*D*n = 2*((4*n)*D) := by
    calc
      8*D*n = 2*4*D*n := rfl
      _ = 2*((4*n)*D) := by ac_rfl
  rw [hc] at hb
  have hAE : good D = 3*(D*D) := rfl

  rw [Int.add_mul]
  omega

/-- Every proper support of an n-dimensional vector passes with normalized
stencil margin at least 1/(16 n), once the positive scaling is undone. -/
theorem every_proper_support (n : Int) (hn : 1≤n) (xs : List Int)
    (hk : (xs.length:Int)+1 ≤ n) :
    let D := denom n
    D*D*s2 xs ≤ defect (good D) (bad D) n xs := by
  dsimp only
  have hnn := Int.mul_le_mul_of_nonneg_left hn (show 0≤n by omega)
  simp only [Int.mul_one] at hnn
  have hd : 4≤denom n := by simp only [denom]; omega
  have hg := Int.mul_nonneg (show (0:Int)≤3 by decide) (sq (denom n))
  have hb := Int.mul_nonneg (show (0:Int)≤8 by decide) (show 0≤denom n-2 by omega)
  change 0≤good (denom n) at hg
  change 0≤bad (denom n) at hb
  have h1 := monotone _ _ (margin n (xs.length:Int) hn hk) (s2 xs) (second_nonneg xs)
  have h2 := at_most_k (good (denom n)) (bad (denom n)) n xs (Int.add_nonneg hg hb)
  omega

/-- The uniform, full-support vector has strictly negative defect. -/
theorem full_support_fails (n : Nat) (hn : 0<n) :
    let D := denom n
    defect (good D) (bad D) n (List.replicate n 1) < 0 := by
  dsimp only
  have hi : 0<(n:Int) := by omega
  have hnn := Int.mul_le_mul_of_nonneg_left (show 1≤(n:Int) by omega) (show 0≤(n:Int) by omega)
  simp only [Int.mul_one] at hnn
  have hd : 4≤denom n := by simp only [denom]; omega
  have hb := Int.mul_pos (show (0:Int)<8 by decide) (show 0<denom n-2 by omega)
  change 0<bad (denom n) at hb
  rw [sharp_on_flat_vector, Int.add_mul]
  have hh : good (denom n)*n - (good (denom n)*n+bad (denom n)*n) =
      0-bad (denom n)*n := by omega
  rw [hh, Int.sub_mul, Int.zero_mul]
  have hpos := Int.mul_pos (Int.mul_pos hb hi) hi
  omega

end ProperSubspace

#print axioms ProperSubspace.ones_cauchy
#print axioms ProperSubspace.at_most_k
#print axioms ProperSubspace.sharp_on_flat_vector
#print axioms ProperSubspace.every_proper_support
#print axioms ProperSubspace.full_support_fails

