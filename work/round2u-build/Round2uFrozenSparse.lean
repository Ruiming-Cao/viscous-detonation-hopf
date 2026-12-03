import Round2uFrozenBasis
import Round2uFrozenJumps

noncomputable section
open scoped BigOperators
namespace HopfSpec.MixedReport.FrozenRows
open PhysicalMatching FrozenMatching LeftArc.WeightedBatch LeftFrame

def srcVal (q : Row) (n : Fin 677) (c : Fin 4) : ℚ :=
  if h : n.val<676 then srcCoeff q ⟨n.val,h⟩ c else 0

def prevVal (q : Row) (n : Fin 677) (c : Fin 4) : ℚ :=
  if h : 0<n.val then entry q (segmentRow ⟨n.val-1,by omega⟩ c) else 0

private theorem jump_single (q j : Row) (i : Fin 676) :
    jump q (displacement (Pi.single j 1)) i =
    (if i.castSucc=node j then (srcCoeff q i (axis j):ℝ)*(nodeWeight (node j):ℝ) else 0) -
    (if i.succ=node j then (entry q (segmentRow i (axis j)):ℝ)*(nodeWeight (node j):ℝ) else 0) := by
  have act (k : Fin 4) :
      (mat i).mulVec (Pi.single (axis j) (nodeWeight (node j):ℝ)) k =
       (block i k (axis j):ℝ)*(nodeWeight (node j):ℝ) := by
    simp [Matrix.mulVec,dotProduct,Pi.single_apply,mul_ite,mat]
  unfold jump
  simp only [mul_sub,Finset.sum_sub_distrib,displacement_single]
  congr 1
  · split_ifs with h
    · simp only [act,srcCoeff,Rat.cast_sum,Rat.cast_mul,Finset.sum_mul,mul_assoc]
    · simp
  · split_ifs with h
    · simp [Pi.single_apply,mul_ite]
    · simp

private theorem src_sum (n : Fin 677) (f : Fin 676 → ℝ) :
    (∑ i, if i.castSucc=n then f i else 0) = if h : n.val<676 then f ⟨n.val,h⟩ else 0 := by
  split_ifs with h
  · have he (i : Fin 676) : i.castSucc=n ↔ i=⟨n.val,h⟩ := by
      simp only [Fin.ext_iff]; rfl
    simp [he]
  · have he (i : Fin 676) : i.castSucc≠n := by
      intro e; have v:=congrArg Fin.val e; change i.val=n.val at v; omega
    simp [he]

private theorem dst_sum (n : Fin 677) (f : Fin 676 → ℝ) :
    (∑ i, if i.succ=n then f i else 0) = if h : 0<n.val then f ⟨n.val-1,by omega⟩ else 0 := by
  split_ifs with h
  · have he (i : Fin 676) : i.succ=n ↔ i=⟨n.val-1,by omega⟩ := by
      simp only [Fin.ext_iff]; change i.val+1=n.val ↔ i.val=n.val-1; omega
    simp [he]
  · have he (i : Fin 676) : i.succ≠n := by
      intro e; have v:=congrArg Fin.val e; change i.val+1=n.val at v; omega
    simp [he]

theorem jumps_single (q j : Row) :
    scaledTrial 208 (Pi.single j 1) q + fourTrial (Pi.single j 1) q =
    (((srcVal q (node j) (axis j)-prevVal q (node j) (axis j))*nodeWeight (node j)/rowWeight q:ℚ):ℝ) := by
  rw [full_jumps]
  simp only [jump_single,Finset.sum_sub_distrib,src_sum,dst_sum]
  by_cases a : (node j).val<676 <;> by_cases b : 0<(node j).val <;>
    simp [srcVal,prevVal,a,b,sub_mul]

#print axioms jumps_single
end HopfSpec.MixedReport.FrozenRows
