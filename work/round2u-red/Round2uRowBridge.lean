import Round2uRowKernel
import Round2uInteger
open scoped BigOperators
namespace HopfSpec.MixedReport.FrozenRows.RowKernel
open FrozenMatching LeftArc.WeightedBatch

private theorem dotMatch (q : Row) (s : Fin 676) (c : Fin 4) :
    (let b := blockWord s.val
     let p := packedA[q.val]!
     atWord p (2+4*s.val)*atWord b c.val +
       atWord p (2+4*s.val+1)*atWord b (4+c.val) +
       atWord p (2+4*s.val+2)*atWord b (8+c.val) +
       atWord p (2+4*s.val+3)*atWord b (12+c.val)) = IntCheck.src q s c := by
  unfold IntCheck.src IntCheck.bi IntCheck.ai wordAt
  simp only [Fin.val_zero,Nat.mul_zero,Nat.zero_add,Nat.add_zero]
  rfl

private theorem matchCol (q : Row) (n : Fin 677) (c : Fin 4) :
    colTick packedA[q.val]! n.val c = IntCheck.colI q n c := by
  unfold colTick IntCheck.colI
  have E (i : Fin 677) : n = i ↔ n.val = i.val := Fin.ext_iff
  simp only [E]
  by_cases h : n.val < 676
  · rw [if_pos h,dif_pos h,dotMatch q ⟨n.val,h⟩ c]
    by_cases h' : 0<n.val
    · rw [if_pos h',dif_pos h']; rfl
    · rw [if_neg h',dif_neg h']; rfl
  · rw [if_neg h,dif_neg h]
    by_cases h' : 0<n.val
    · rw [if_pos h',dif_pos h']; rfl
    · rw [if_neg h',dif_neg h']; rfl

theorem ab_eq (q j : Row) :
    ab packedA[q.val]! q.val j.val = |IntCheck.numerator q j| := by
  change |(if q.val=j.val then weight (q.val/4)*unit^2 else 0) -
       colTick packedA[q.val]! (node j).val (axis j)*weight (j.val/4)| = _
  rw [matchCol]
  simp only [IntCheck.numerator,Fin.ext_iff]
  rfl

theorem sum_eq (q : Row) :
    (∑ j : Row, |coeff q j|) =
      (sumFrom (ab packedA[q.val]! q.val) 0 2708 : ℚ)/(IntCheck.denominator q : ℚ) := by
  have hp : (0:ℚ)<IntCheck.denominator q := by exact_mod_cast IntCheck.denominator_pos q
  simp_rw [IntCheck.coeff_eq,abs_div,abs_of_pos hp,←Int.cast_abs,←ab_eq]
  rw [←Finset.sum_div,sumFrom_fin]
  simp

end HopfSpec.MixedReport.FrozenRows.RowKernel
