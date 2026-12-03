import MatchingFrozenData
import LeftArcCalibrated
import LeftArcQuarter
import MatchingTrialBlocks

noncomputable section
namespace HopfSpec.FrozenMatching
open LeftArc LeftArcNodes

/-- Index of the incoming node in the 677-node frozen weight vector. -/
def nodeIndex (i : Fin 352) : Fin 677 := ⟨i.val,by omega⟩

set_option maxRecDepth 20000
theorem left_node_weights : ∀ i : Fin 352, nodeWeight (nodeIndex i) ≤ (2:ℚ)/10^19 := by
  decide +kernel

theorem left_box_entry (i : Fin 352) {x : ProfilePoint}
    (hx : ‖x-corrected i.castSucc‖ ≤ (nodeWeight (nodeIndex i):ℝ)) : ‖x‖ ≤ 2/10^13 := by
  have hw : (nodeWeight (nodeIndex i):ℝ) ≤ (2:ℝ)/10^19 := by
    simpa only [Rat.cast_div,Rat.cast_pow,Rat.cast_ofNat] using
      (Rat.cast_le (K:=ℝ)).mpr (left_node_weights i)
  exact corrected_entry ((hx.trans hw).trans (by norm_num))

/-- The same reference propagator may be chosen for every box and every
    admissible nonlinear flow, including the physical center-residual witness. -/
theorem local_reference_variation {U : NodeEvolution} (flow : NodeFlow baseField U)
    {L : ℝ → StateOperator} (l0 : L 0=ContinuousLinearMap.id ℝ ProfilePoint)
    (leq : ∀ h, solvesOn (fun _ => baseMatrix) (fun s => L s h) 0 1)
    (i : Fin 352) {x : ProfilePoint}
    (hx : ‖x-corrected i.castSucc‖ ≤ (nodeWeight (nodeIndex i):ℝ)) :
    HasFDerivAt (U (1/4)) (fderiv ℝ (U (1/4)) x) x ∧
      ‖fderiv ℝ (U (1/4)) x-L (1/4)‖ ≤ 1/140000 := by
  have he := left_box_entry i hx
  have ht : (1/4:ℝ) ∈ quarter := ⟨by norm_num,le_rfl⟩
  obtain ⟨V,v0,vd,veq⟩ := flow.variation x he
  have value s (hs : s ∈ quarter) : V s=fderiv ℝ (U s) x :=
    ((vd s (quarter_subset hs)).1.fderiv).symm
  have r := local_remainders flow he v0 veq l0 leq
    (fun s hs => (quarter_node_bounds flow he hs).1)
    (fun s hs => (value s hs) ▸ (quarter_node_bounds flow he hs).2.2) ht
  exact ⟨(quarter_node_bounds flow he ht).2.1,(value _ ht) ▸ r.2⟩

theorem local_dyadic_variation {U : NodeEvolution} (flow : NodeFlow baseField U)
    (i : Fin 352) {x : ProfilePoint}
    (hx : ‖x-corrected i.castSucc‖ ≤ (nodeWeight (nodeIndex i):ℝ)) :
    HasFDerivAt (U (1/4)) (fderiv ℝ (U (1/4)) x) x ∧
      ∀ h : ProfilePoint, ‖fderiv ℝ (U (1/4)) x h-dyadicMatrix.mulVec h‖ ≤
        (1/140000+564/10^15)*‖h‖ := by
  obtain ⟨L,l0,leq⟩ := linear_reference
  obtain ⟨reg,bd⟩ := local_reference_variation flow l0 leq i hx
  refine ⟨reg,fun h => ?_⟩
  have first := ((fderiv ℝ (U (1/4)) x-L (1/4)).le_opNorm h).trans
    (mul_le_mul_of_nonneg_right bd (norm_nonneg h))
  have second := BurntQuarterMatrix.matrix_error_of_rate calibrated_rate_mem l0 leq h
  have tr := norm_sub_le_norm_sub_add_norm_sub (fderiv ℝ (U (1/4)) x h) (L (1/4) h) (dyadicMatrix.mulVec h)
  change ‖fderiv ℝ (U (1/4)) x h-L (1/4) h‖ ≤ _ at first
  linarith only [tr,first,second]

/-- Difference between the true shooting derivative and the frozen forward
    transition on each entire incoming box. -/
theorem local_variation {U : NodeEvolution} (flow : NodeFlow baseField U)
    (i : Fin 352) {x : ProfilePoint}
    (hx : ‖x-corrected i.castSucc‖ ≤ (nodeWeight (nodeIndex i):ℝ)) :
    HasFDerivAt (U (1/4)) (fderiv ℝ (U (1/4)) x) x ∧
      ∀ h : ProfilePoint, ‖fderiv ℝ (U (1/4)) x h-(MatchingTrialBlocks.block i).mulVec h‖ ≤
        (1/140000+564/10^15+8/10^12)*‖h‖ := by
  obtain ⟨reg,dyadic⟩ := local_dyadic_variation flow i hx
  refine ⟨reg,fun h => ?_⟩
  have matrix := MatchingTrialBlocks.block_error i h
  rw [norm_sub_rev] at matrix
  have tr := norm_sub_le_norm_sub_add_norm_sub (fderiv ℝ (U (1/4)) x h)
    (dyadicMatrix.mulVec h) ((MatchingTrialBlocks.block i).mulVec h)
  linarith only [tr,dyadic h,matrix,norm_nonneg h]

#print axioms left_node_weights
#print axioms left_box_entry
#print axioms local_reference_variation
#print axioms local_dyadic_variation
#print axioms local_variation
end HopfSpec.FrozenMatching
