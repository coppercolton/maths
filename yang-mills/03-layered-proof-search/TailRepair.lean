import Lean

/-! Finite signed tail estimates as integer-scaled identities: useful only
when an actual row/tail budget has been proved independently. -/
namespace TailRepair

private theorem sq (x : Int) : 0≤x*x := by
  by_cases h : 0≤x
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

private theorem young_pm (x y : Int) :
    x*y+x*y ≤ x*x+y*y ∧ -(x*y+x*y) ≤ x*x+y*y := by
  have hm := sq (x-y)
  have hp := sq (x+y)
  simp only [Int.mul_add, Int.add_mul, Int.mul_sub, Int.sub_mul, Int.mul_comm y x] at hm hp
  omega

/-- For an omitted matrix pair w and cap≥|w|, the symmetric cross term lies
between plus and minus its endpoint budget. -/
theorem pair_tail (x y w cap : Int) (h₁ : w≤cap) (h₂ : -w≤cap) :
    -(cap*(x*x+y*y)) ≤ w*(x*y+x*y) ∧ w*(x*y+x*y) ≤ cap*(x*x+y*y) := by
  have h₀ : 0≤cap := by omega
  obtain ⟨hu,hl⟩ := young_pm x y
  let t := x*y+x*y
  have p := Int.mul_le_mul_of_nonneg_left hu h₀
  have m := Int.mul_le_mul_of_nonneg_left hl h₀
  rw [Int.mul_neg] at m
  by_cases ht : 0≤t
  · have hw := Int.mul_le_mul_of_nonneg_left h₁ ht
    have hz := Int.mul_le_mul_of_nonneg_left h₂ ht
    change 0≤x*y+x*y at ht
    simp only [t, Int.mul_comm, Int.mul_neg, Int.neg_mul] at hw hz
    simp only [Int.mul_comm] at p m ⊢
    omega
  · have ht' : 0≤ -t := by omega
    have hw := Int.mul_le_mul_of_nonneg_left h₁ ht'
    have hz := Int.mul_le_mul_of_nonneg_left h₂ ht'
    simp only [t, Int.mul_comm, Int.mul_neg, Int.neg_mul, Int.neg_neg] at hw hz
    simp only [Int.mul_comm] at p m ⊢
    omega

structure Pair where
  x : Int
  y : Int
  w : Int
  cap : Int

def tail : List Pair → Int
  | [] => 0
  | a::as => a.w*(a.x*a.y+a.x*a.y)+tail as

def mass : List Pair → Int
  | [] => 0
  | a::as => a.cap*(a.x*a.x+a.y*a.y)+mass as

theorem tail_bound (ps : List Pair) (h : ∀ a, a∈ps → a.w≤a.cap ∧ -a.w≤a.cap) :
    -mass ps ≤ tail ps ∧ tail ps≤mass ps := by
  induction ps with
  | nil => simp [tail,mass]
  | cons a as ih =>
    have ha := h a (List.Mem.head _)
    have hb := ih (fun b hb => h b (List.Mem.tail _ hb))
    have hc := pair_tail a.x a.y a.w a.cap ha.1 ha.2
    simp only [tail,mass]
    omega

/-- Given a proved normalized block cap q and row budget epsilon, the full
form has cap q+epsilon. M is the already-grouped endpoint budget. -/
theorem repair (q epsilon V block : Int) (ps : List Pair)
    (h : ∀ a, a∈ps → a.w≤a.cap ∧ -a.w≤a.cap)
    (hlocal : block≤q*V) (hrow : mass ps≤epsilon*V) :
    block+tail ps≤(q+epsilon)*V := by
  have ht := (tail_bound ps h).2
  rw [Int.add_mul]
  omega

/-- Aligned two-block witness: no smaller universal coefficient follows from
those two budgets alone. Each singleton sees q, and the orthogonal
difference sees q−epsilon. -/
theorem aligned_sharp (q epsilon : Int) :
    let x := (1:Int)
    let y := (1:Int)
    let V := x*x+y*y
    let ps := [{x:=x,y:=y,w:=epsilon,cap:=epsilon}]
    q*V + tail ps = (q+epsilon)*V := by
  dsimp [tail]
  rw [Int.add_zero, Int.add_mul]

end TailRepair

#print axioms TailRepair.pair_tail
#print axioms TailRepair.tail_bound
#print axioms TailRepair.repair
#print axioms TailRepair.aligned_sharp
