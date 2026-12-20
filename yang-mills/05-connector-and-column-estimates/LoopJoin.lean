import Lean

/-! Exact 2×2 trace identity underlying SU(2) normalized-trace loop joining.
The file checks integer polynomial identities; the same expansion applies to
complex entries. In SL₂, the adjugate appearing here is the inverse. -/
namespace LoopJoin

structure Mat2 where
  a : Int
  b : Int
  c : Int
  d : Int

def trace (A : Mat2) := A.a+A.d
def det (A : Mat2) := A.a*A.d-A.b*A.c

def mul (A B : Mat2) : Mat2 :=
  ⟨A.a*B.a+A.b*B.c, A.a*B.b+A.b*B.d, A.c*B.a+A.d*B.c, A.c*B.b+A.d*B.d⟩

def adj (A : Mat2) : Mat2 := ⟨A.d,-A.b,-A.c,A.a⟩
def scalar (x : Int) : Mat2 := ⟨x,0,0,x⟩

theorem mul_adj (A : Mat2) : mul A (adj A)=scalar (det A) := by
  cases A
  simp only [mul,adj,scalar,det,Int.mul_neg,Int.neg_mul,Int.mul_neg,Int.mul_comm]
  congr 1 <;> omega

theorem adj_mul (A : Mat2) : mul (adj A) A=scalar (det A) := by
  cases A
  simp only [mul,adj,scalar,det,Int.neg_mul,Int.mul_neg,Int.mul_comm]
  congr 1 <;> omega

theorem determinant_one_is_inverse (A : Mat2) (h : det A=1) :
    mul A (adj A)=scalar 1 ∧ mul (adj A) A=scalar 1 := by
  rw [mul_adj,adj_mul,h]
  exact ⟨rfl,rfl⟩

/-- With τ=trace/2, this says τ(A)τ(B)=(τ(AB)+τ(AB⁻¹))/2 for det B=1.
It is an exact polynomial identity, not probabilistic factorization. -/
theorem trace_join (A B : Mat2) :
    trace (mul A B)+trace (mul A (adj B))=trace A*trace B := by
  simp only [trace,mul,adj,Int.mul_neg,Int.mul_add,Int.add_mul]
  omega

end LoopJoin

#print axioms LoopJoin.mul_adj
#print axioms LoopJoin.adj_mul
#print axioms LoopJoin.determinant_one_is_inverse
#print axioms LoopJoin.trace_join
