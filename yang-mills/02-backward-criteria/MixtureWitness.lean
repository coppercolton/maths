import Lean

/-! Sharp basis-versus-all-vectors countermodel. In an unnormalized eigenbasis
(s,t) the centered transfer has eigenvalues P/D and 1/D. Think of independent
stationary binary noise channels on fair signs. All polynomial identities below
are verified over integer coefficients, without using floating point.
The probability-space/product-chain identification is explained in FormalNotes.md. -/
namespace MixtureWitness

def den (n : Int) := n+1+(n+1)
def slow (n : Int) := n+n+1
def norm2 (x y : Int) := x*x+y*y
def m1 (n x y : Int) := slow n*x*x + y*y
def m2 (n x y : Int) := slow n*slow n*x*x + y*y
/-- Twice D² times C(2) + C(0)/2 − 3 C(1)/2. Nonnegativity means
that the vector passes the three-time test with target 1/2. -/
def stencil (n x y : Int) :=
  m2 n x y + m2 n x y + den n * den n * norm2 x y
    - den n * (m1 n x y + m1 n x y + m1 n x y)

macro "expandWitness" : tactic => `(tactic|
  (simp [den, slow, norm2, m1, m2, stencil, Int.mul_add, Int.add_mul,
      Int.mul_comm, Int.mul_left_comm, Int.mul_assoc] <;> omega))

/-- e=s+t and f=s−t are orthogonal of equal norm, and span; their normalized
versions both give exactly 1/2 at one time-step. They also pass the stencil. -/
theorem both_basis_pass (n : Int) (h : 0 ≤ n) :
    (1:Int)*1+1*(-1)=0 ∧ norm2 1 1 = norm2 1 (-1) ∧
    m1 n 1 1+m1 n 1 1 = den n*norm2 1 1 ∧
    m1 n 1 (-1)+m1 n 1 (-1) = den n*norm2 1 (-1) ∧
    0 ≤ stencil n 1 1 ∧ 0 ≤ stencil n 1 (-1) := by
  have hs := Int.mul_nonneg h h
  have hmul : n*(n*2)=n*n+n*n := by
    conv => lhs; rw [show (2:Int)=1+1 from rfl, Int.mul_add, Int.mul_one, Int.mul_add]
  refine ⟨by decide, by decide, ?_, ?_, ?_, ?_⟩ <;> expandWitness

/-- The half-sum of the two vectors is s=(1,0). For positive n, its stencil
has the wrong sign, although the two basis tests passed. -/
theorem mixture_fails (n : Int) (h : 0<n) :
    (1:Int)+1=2*1 ∧ (1:Int)+(-1)=2*0 ∧
    stencil n 1 0 = -(n+n) ∧ stencil n 1 0 < 0 ∧
    m1 n 1 0 = slow n ∧ den n = slow n+1 := by
  refine ⟨by decide, by decide, ?_, ?_, ?_, ?_⟩ <;> expandWitness

/-- For each proposed nonnegative rational bound a/b<1, there is a
finite member of the family whose mixture has Rayleigh factor above a/b. -/
theorem no_uniform_bound (a b : Int) (ha : 0≤a) (hab : a<b) :
    ∃ n : Int, 0<n ∧ a*den n < b*slow n := by
  have hb : 0<b := by omega
  have hpos : 0≤slow b := by dsimp [slow]; omega
  have h₁ := Int.mul_nonneg (show 0≤b-a-1 by omega) hpos
  have h₂ : a<slow b := by dsimp [slow]; omega
  refine ⟨b,hb,?_⟩
  have he : den b = slow b+1 := by simp [den, slow]; omega
  rw [he, Int.mul_add, Int.mul_one]
  simp only [Int.sub_mul, Int.one_mul] at h₁
  omega

/-- For the independent-sign realization, the remaining centered product
character st has eigenvalue slow(n)/D², which also lies below 1/2. -/
theorem product_character_fast (n : Int) (h : 0≤n) :
    0<slow n ∧ slow n+slow n ≤ den n*den n := by
  have hs := Int.mul_nonneg h h
  constructor <;> expandWitness

end MixtureWitness

#print axioms MixtureWitness.both_basis_pass
#print axioms MixtureWitness.mixture_fails
#print axioms MixtureWitness.no_uniform_bound
#print axioms MixtureWitness.product_character_fast
