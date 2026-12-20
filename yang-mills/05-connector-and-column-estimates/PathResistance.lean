import Lean

/-! Sharp path resistance bound. A list entry is (resistance, slope).
Common denominators turn any finite rational resistance/slope data into this
integer version. Edge conductance is reciprocal to positive resistance in the
paper application; no Markov or Wilson assumptions are encoded here. -/
namespace PathResistance

abbrev Route := List (Int × Int)

def totalR : Route → Int
  | [] => 0
  | (r,_)::xs => r+totalR xs

def displacement : Route → Int
  | [] => 0
  | (r,x)::xs => r*x+displacement xs

def energy : Route → Int
  | [] => 0
  | (r,x)::xs => r*(x*x)+energy xs

def centeredEnergy (x : Int) : Route → Int
  | [] => 0
  | (r,y)::ys => r*((x-y)*(x-y))+centeredEnergy x ys

def defect (xs : Route) : Int :=
  totalR xs * energy xs - displacement xs * displacement xs

private theorem square (x : Int) : 0≤x*x := by
  by_cases h : 0≤x
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

private theorem centered_nonnegative (x : Int) (xs : Route)
    (hs : ∀ r y, (r,y)∈xs → 0≤r) : 0≤centeredEnergy x xs := by
  induction xs with
  | nil => simp [centeredEnergy]
  | cons a as ih =>
    rcases a with ⟨r,y⟩
    exact Int.add_nonneg
      (Int.mul_nonneg (hs r y (List.Mem.head _)) (square (x-y)))
      (ih (fun r y hy => hs r y (List.Mem.tail _ hy)))

theorem centered_identity (x : Int) (xs : Route) :
    centeredEnergy x xs = energy xs - (x*displacement xs+x*displacement xs)
      + totalR xs*(x*x) := by
  induction xs with
  | nil => simp [centeredEnergy,energy,displacement,totalR]
  | cons a as ih =>
    rcases a with ⟨r,y⟩
    simp only [centeredEnergy,energy,displacement,totalR,ih,Int.mul_sub,Int.sub_mul,
      Int.mul_add,Int.add_mul]
    simp only [Int.mul_comm,Int.mul_assoc,Int.mul_left_comm]
    omega

theorem defect_add (r x : Int) (xs : Route) :
    defect ((r,x)::xs) = defect xs + r*centeredEnergy x xs := by
  rw [centered_identity]
  simp only [defect,energy,displacement,totalR,Int.mul_sub,Int.sub_mul,
    Int.mul_add,Int.add_mul]
  simp only [Int.mul_comm,Int.mul_assoc,Int.mul_left_comm]
  omega

/-- Weighted finite Cauchy–Schwarz, with a path's resistance as its cost. -/
theorem resistance_bound (xs : Route) (hs : ∀ r y, (r,y)∈xs → 0≤r) :
    displacement xs * displacement xs ≤ totalR xs * energy xs := by
  have hh : 0≤defect xs := by
    induction xs with
    | nil => simp [defect,energy,displacement,totalR]
    | cons a as ih =>
      rcases a with ⟨r,x⟩
      rw [defect_add]
      exact Int.add_nonneg
        (ih (fun r y h => hs r y (List.Mem.tail _ h)))
        (Int.mul_nonneg (hs r x (List.Mem.head _))
          (centered_nonnegative x as (fun r y h => hs r y (List.Mem.tail _ h))))
  dsimp [defect] at hh
  omega

def flat (x : Int) (rs : List Int) : Route := rs.map (fun r => (r,x))

private theorem flat_id (x : Int) (rs : List Int) :
    displacement (flat x rs)=x*totalR (flat x rs) ∧
    energy (flat x rs)=(x*x)*totalR (flat x rs) := by
  induction rs with
  | nil => simp [flat,energy,displacement,totalR]
  | cons r rs ih =>
    obtain ⟨hd,he⟩ := ih
    change r*x+displacement (flat x rs)=x*(r+totalR (flat x rs)) ∧
      r*(x*x)+energy (flat x rs)=(x*x)*(r+totalR (flat x rs))
    rw [hd,he,Int.mul_add,Int.mul_add]
    simp [Int.mul_comm]

/-- Constant potential drop per unit resistance saturates the bound. -/
theorem flat_exact (x : Int) (rs : List Int) : defect (flat x rs)=0 := by
  obtain ⟨hd,he⟩ := flat_id x rs
  unfold defect
  rw [hd,he]
  have h : totalR (flat x rs)*((x*x)*totalR (flat x rs)) =
      x*totalR (flat x rs)*(x*totalR (flat x rs)) := by ac_rfl
  rw [h,Int.sub_self]

end PathResistance

#print axioms PathResistance.centered_identity
#print axioms PathResistance.defect_add
#print axioms PathResistance.resistance_bound
#print axioms PathResistance.flat_exact
