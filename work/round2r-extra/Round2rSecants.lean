import Round2qPhysical

noncomputable section
namespace HopfSpec.MixedReport
open Set Metric FrozenMatching LeftArc.WeightedBatch PhysicalMatching
open scoped NNReal
open private finalTransfer in fourBlockError
open private nodes_diff in four_increment_sub_trial
set_option maxRecDepth 6000
set_option maxHeartbeats 1200000

private def srcMap (i : Fin 677) : RowArray →L[ℝ] ProfilePoint :=
  ContinuousLinearMap.pi fun k => (nodeWeight i:ℝ) •
    (ContinuousLinearMap.proj (nodeRow i k) : RowArray →L[ℝ] ℝ)

private def blockMap (j : Fin 4) : StateOperator :=
  ContinuousLinearMap.pi fun k => ∑ l, finalBlock j k l •
    (ContinuousLinearMap.proj l : ProfilePoint →L[ℝ] ℝ)

private theorem block_apply (j : Fin 4) (v : ProfilePoint) :
    blockMap j v=(finalBlock j).mulVec v := by
  ext k
  simp [blockMap,Matrix.mulVec,dotProduct,ContinuousLinearMap.sum_apply]

private def applyFour : (Fin 4→ProfilePoint) →L[ℝ] RowArray :=
  ContinuousLinearMap.pi fun q => (rowWeight q:ℝ)⁻¹ •
    ∑ j : Fin 4, ∑ k : Fin 4, (entry q (segmentRow (fourArc j) k):ℝ) •
      ((ContinuousLinearMap.proj k : ProfilePoint →L[ℝ] ℝ).comp
        (ContinuousLinearMap.proj j : (Fin 4→ProfilePoint) →L[ℝ] ProfilePoint))

private theorem applyFour_eq (a : Fin 4→ProfilePoint) : applyFour a=finalTransfer a := by
  funext q
  simp [applyFour,finalTransfer,ContinuousLinearMap.sum_apply,div_eq_inv_mul]

private def fourRem (z : RowArray) : RowArray :=
  applyFour fun j => physicalEndpoints (fourArc j) (nodes z (fourArc j).castSucc) -
    blockMap j (nodes z (fourArc j).castSucc)

private def remJac (z : RowArray) : RowArray →L[ℝ] RowArray :=
  applyFour.comp (ContinuousLinearMap.pi fun j =>
    ((fderiv ℝ (physicalEndpoints (fourArc j)) (nodes z (fourArc j).castSucc)) -
      blockMap j).comp (srcMap (fourArc j).castSucc))

private theorem rem_deriv {z : RowArray} (hz : z∈closedBall 0 1) :
    HasFDerivAt fourRem (remJac z) z := by
  apply applyFour.hasFDerivAt.comp z
  apply hasFDerivAt_pi.mpr
  intro j
  let i := fourArc j
  have hi : (672 : ℕ) ≤ i.val := by dsimp [i,fourArc]; omega
  have h := (VolumeFlow.open_derivative ⟨_,right_valid hz i hi⟩).2
  obtain ⟨V,_,dj,_⟩ := h
  have df : DifferentiableAt ℝ (physicalEndpoints i) (nodes z i.castSucc) := by
    simpa only [physicalEndpoints,if_neg (not_lt.mpr hi)] using
      (dj (1/4) (by norm_num)).differentiableAt
  have src : HasFDerivAt (fun u => nodes u i.castSucc) (srcMap i.castSucc) z :=
    (srcMap i.castSucc).hasFDerivAt.const_add (TransitionMatching.archivedCenters i.castSucc)
  exact (df.hasFDerivAt.sub (blockMap j).hasFDerivAt).comp z src

private theorem error_eq (x y : RowArray) :
    fourBlockError physicalEndpoints x y=fourRem y-fourRem x := by
  unfold fourRem
  rw [←map_sub,applyFour_eq]
  apply congrArg finalTransfer
  funext j
  let i := fourArc j
  rw [←nodes_diff x y i.castSucc,←block_apply,map_sub]
  simp only [Pi.sub_apply]
  abel

/-- Signed action of the four physical derivative defects in the frozen row coordinates. -/
def fourDerivativeError (z d : RowArray) (q : Row) : ℝ :=
  (∑ j : Fin 4, ∑ k : Fin 4, (entry q (segmentRow (fourArc j) k):ℝ) *
    ((fderiv ℝ (physicalEndpoints (fourArc j)) (nodes z (fourArc j).castSucc)
      (displacement d (fourArc j).castSucc)) k -
      ((finalBlock j).mulVec (displacement d (fourArc j).castSucc)) k)) / (rowWeight q:ℝ)

private theorem jac_apply (z d : RowArray) : remJac z d = fourDerivativeError z d := by
  change applyFour _=_
  rw [applyFour_eq]
  funext q
  simp only [finalTransfer,ContinuousLinearMap.pi_apply,ContinuousLinearMap.comp_apply,
    ContinuousLinearMap.sub_apply,Pi.sub_apply,block_apply,fourDerivativeError]
  rfl

/-- The same signed derivative budget controls every secant in the full closed box. -/
theorem four_secant_of_pointwise {β : ℝ} (hb : 0≤β)
    (bound : ∀ z∈closedBall (0:RowArray) 1, ∀ d, ‖fourDerivativeError z d‖≤β*‖d‖)
    {x y : RowArray} (hx : x∈closedBall 0 1) (hy : y∈closedBall 0 1) :
    ‖fourBlockError physicalEndpoints x y‖≤β*‖y-x‖ := by
  let b : ℝ≥0 := ⟨β,hb⟩
  have op z (hz : z∈closedBall (0:RowArray) 1) : ‖remJac z‖₊ ≤ b :=
    NNReal.coe_le_coe.mp (ContinuousLinearMap.opNorm_le_bound _ hb
      (fun d => by simpa only [jac_apply] using bound z hz d))
  have lip := (convex_closedBall (0:RowArray) (1:ℝ)).lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
    (fun z hz => (rem_deriv hz).hasFDerivWithinAt) op
  rw [error_eq]
  simpa only [dist_eq_norm] using lip.dist_le_mul y hy x hx

#print axioms four_secant_of_pointwise
end HopfSpec.MixedReport
