import Round2hRemaining
import Round2iLinearError

noncomputable section
open Set
namespace HopfSpec.PhysicalMatching
open FrozenMatching LeftArc.WeightedBatch

/-- These are precisely the remaining reports, on global arcs 464 through 670. -/
def earlierDerivatives : Prop := ∀ j : Fin 207, let i := remainingIndex (by decide) j
  ∀ x, wholeBox i x → reportAt i x

theorem budget_of_terminal_report (last : ∀ x, wholeBox 255 x → reportAt 255 x)
    (earlier : earlierDerivatives) {p : NodeArray} (hp : oldBoxes p) (ht : tailBoxes p)
    (v : NodeArray) (hv : unitDirections v) (q : Row) :
    |fderiv ℝ (prefixJumps endpoint) p v q-prefixTrial v q|/(rowWeight q:ℝ)≤103402/10^6 := by
  apply derivative_after_reuse _ hp ht v hv q
  intro j
  by_cases h : j.val<207
  · exact earlier ⟨j.val,h⟩
  · have idx : remainingIndex (by decide) j=255 := Fin.ext (by
      change 48+j.val=255
      have := j.isLt
      omega)
    dsimp only
    rw [idx]
    exact last

private theorem frozen_row_bound (k : Fin 4) : (∑ j, |TransitionNodes.rawBlock 319 k j|) ≤ 29/2 := by
  revert k
  decide +kernel

theorem last_frozen_norm : ‖frozenOperator 255‖ ≤ (29/2:ℝ) := by
  apply ContinuousLinearMap.opNorm_le_bound _ (by norm_num)
  intro v
  apply (pi_norm_le_iff_of_nonneg (mul_nonneg (by norm_num) (norm_nonneg v))).mpr
  intro k
  have rows := (Rat.cast_le (K:=ℝ)).mpr (frozen_row_bound k)
  push_cast at rows
  change |(frozenOperator 255 v) k|≤_
  simp only [frozenOperator,ContinuousLinearMap.pi_apply,ContinuousLinearMap.sum_apply,
    ContinuousLinearMap.smul_apply,ContinuousLinearMap.proj_apply,smul_eq_mul]
  calc _ ≤ ∑ j, |TransitionNodes.block (arc 255) k j * v j| := Finset.abs_sum_le_sum_abs _ _
       _ ≤ ∑ j, |TransitionNodes.block (arc 255) k j| * ‖v‖ := by
          apply Finset.sum_le_sum
          intro j _
          rw [abs_mul]
          exact mul_le_mul_of_nonneg_left (norm_le_pi_norm v j) (abs_nonneg _)
       _ ≤ _ := by rw [←Finset.sum_mul]; exact mul_le_mul_of_nonneg_right rows (norm_nonneg v)

/-- A solution that exactly matches the last two nodes must move them by at
    least this much in aggregate. The first component of the signed residual
    and the whole-entrance secant bound refer to the same physical map. -/
theorem last_correction_of_report (hr : ∀ z, wholeBox 255 z → reportAt 255 z)
    {x y : ProfilePoint} (hx : wholeBox 255 x) (matchxy : endpoint x=y) :
    (7/10^16:ℝ) < 15*‖x-TransitionMatching.archivedCenters (src 255)‖+
      ‖y-TransitionMatching.archivedCenters (dst 255)‖ := by
  let a := TransitionMatching.archivedCenters (src 255)
  let b := TransitionMatching.archivedCenters (dst 255)
  have ha : wholeBox 255 a := by
    change ‖a-a‖ ≤ _
    rw [sub_self,norm_zero]
    exact (Rat.cast_pos.mpr (nodeWeight_pos _)).le
  have jump : (7/10^16:ℝ)<‖endpoint a-b‖ := by
    have neg := last_center_strict
    change (endpoint a-b) 0 < -(7/10^16:ℝ) at neg
    have n := norm_le_pi_norm (endpoint a-b) 0
    rw [Real.norm_eq_abs] at n
    linarith only [neg,neg_le_abs ((endpoint a-b) 0),n]
  have rem := last_secant_of_report hr hx ha
  have lin := (frozenOperator 255).le_opNorm (x-a)
  have bound := mul_le_mul_of_nonneg_right last_frozen_norm (norm_nonneg (x-a))
  have tri := norm_add_le ((endpoint x-endpoint a)-frozenOperator 255 (x-a)) (frozenOperator 255 (x-a))
  rw [sub_add_cancel] at tri
  have dif : ‖endpoint x-endpoint a‖ ≤ 15*‖x-a‖ := by linarith only [rem,lin,bound,tri,norm_nonneg (x-a)]
  have total := norm_add_le (endpoint a-endpoint x) (endpoint x-b)
  rw [sub_add_sub_cancel, norm_sub_rev (endpoint a) (endpoint x)] at total
  rw [matchxy] at dif total
  exact jump.trans_le (total.trans (add_le_add_right dif _))

#print axioms budget_of_terminal_report
#print axioms last_frozen_norm
#print axioms last_correction_of_report
end HopfSpec.PhysicalMatching
