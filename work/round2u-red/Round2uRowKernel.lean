import Round2uFrozenCoeff

open scoped BigOperators
namespace HopfSpec.MixedReport.FrozenRows.RowKernel
open FrozenMatching LeftArc.WeightedBatch LeftFrame

def ticks (w : ℕ) : ℤ :=
  if w < 2^63 then (absTicks w:ℤ) else -(absTicks w:ℤ)
def unit : ℤ := 2^1074
def atWord (p i : ℕ) := ticks ((p >>> (64*i)) % 2^64)
def weight (n : ℕ) := ticks packedWeights[n]!
def blockWord (n : ℕ) : ℕ :=
  if n < 352 then MatchingTrialBlocks.bits[n]! else TransitionNodes.blockWords[n-352]!
def lword (i : Fin 2) (k : Fin 4) := (frozenLeftCoeff i k*(unit:ℚ)).num

def colTick (p n : ℕ) (c : Fin 4) : ℤ :=
  (if n < 676 then
    let b := blockWord n
    atWord p (2+4*n)*atWord b c.val+
      atWord p (2+4*n+1)*atWord b (4+c.val)+
      atWord p (2+4*n+2)*atWord b (8+c.val)+
      atWord p (2+4*n+3)*atWord b (12+c.val) else 0) -
    (if 0<n then atWord p (2+4*(n-1)+c.val)*unit else 0) +
    ((if n=672 ∧ c=0 then atWord p 2706*unit else 0)+
    (if n=676 ∧ (c=2 ∨ c=3) then atWord p 2707*unit else 0))+
    (if n=0 then atWord p 0*lword 0 c+atWord p 1*lword 1 c else 0)

def ab (p q j : ℕ) : ℤ :=
  |(if q=j then weight (q/4)*unit^2 else 0)-
    colTick p (j/4) ⟨j%4,Nat.mod_lt _ (by decide)⟩ * weight (j/4)|

def sumFrom (f : ℕ → ℤ) (s : ℕ) : ℕ → ℤ
  | 0 => 0
  | n+1 => sumFrom f s n + f (s+n)

theorem sumFrom_fin (f : ℕ → ℤ) (s n : ℕ) :
    sumFrom f s n = ∑ j : Fin n, f (s+j.val) := by
  induction n with
  | zero => simp [sumFrom]
  | succ n h => rw [Fin.sum_univ_castSucc]; simp [sumFrom,h]

theorem sumFrom_add (f : ℕ → ℤ) (s m n : ℕ) :
    sumFrom f s (m+n) = sumFrom f s m + sumFrom f (s+m) n := by
  induction n with
  | zero => simp [sumFrom]
  | succ n h => simp [sumFrom,Nat.add_assoc,h,add_assoc]

def packed2706 : ℕ := (packed_f64_rows "row2706.bin" 1 2708)[0]!
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem raw_row_identity : packed2706 = packedA[2706]! := by decide +kernel

end HopfSpec.MixedReport.FrozenRows.RowKernel
