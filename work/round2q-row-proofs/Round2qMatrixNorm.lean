import Round2qTrial

noncomputable section
namespace HopfSpec.MixedReport
open FrozenMatching PhysicalMatching LeftArc.WeightedBatch LeftFrame
open scoped BigOperators
open private finalTransfer from Round2qTrial

private def displaceLin : RowArray →ₗ[ℝ] NodeArray where
  toFun := displacement
  map_add' x y := by ext i k; simp [displacement,mul_add]
  map_smul' c x := by ext i k; simp [displacement,mul_left_comm]

private def normalizeLin : RowArray →ₗ[ℝ] RowArray where
  toFun x q := x q/(rowWeight q:ℝ)
  map_add' x y := by ext q; simp [add_div]
  map_smul' c x := by ext q; simp [mul_div_assoc]

private def sourceLin {n : ℕ} (M : Fin n → Matrix (Fin 4) (Fin 4) ℝ)
    (s t : Fin n → Fin 677) : NodeArray →ₗ[ℝ] (Fin n → ProfilePoint) where
  toFun x i := (M i).mulVec (x (s i))-x (t i)
  map_add' x y := by ext i k; simp [Matrix.mulVec_add]; ring
  map_smul' c x := by ext i k; simp [Matrix.mulVec_smul,mul_sub]

private def prefixLin : NodeArray →ₗ[ℝ] RowArray :=
  firstTransfer.toLinearMap.comp (sourceLin MatchingTrialBlocks.block nodeIndex nextIndex) +
  TransitionMatching.transfer.toLinearMap.comp (sourceLin
    (fun i => TransitionNodes.block (TransitionMatching.segment i)) TransitionMatching.src TransitionMatching.dst) +
  PhysicalMatching.transfer.toLinearMap.comp (sourceLin
    (fun i => TransitionNodes.block (arc i)) src dst)

private def boundaryLin : NodeArray →ₗ[ℝ] RowArray where
  toFun := boundaryTrial
  map_add' x y := by ext q; simp [boundaryTrial]; ring
  map_smul' c x := by ext q; simp [boundaryTrial]; ring

private def injectLin : CutoffPoint →ₗ[ℝ] RowArray where
  toFun := injectLeft
  map_add' x y := by ext q; simp [injectLeft,Pi.single_apply]; split_ifs <;> ring
  map_smul' c x := by ext q; simp [injectLeft,Pi.single_apply]; split_ifs <;> ring

private def fourTransferLin : (Fin 4 → ProfilePoint) →ₗ[ℝ] RowArray where
  toFun := finalTransfer
  map_add' x y := by ext q; simp [finalTransfer,mul_add,Finset.sum_add_distrib,add_div]
  map_smul' c x := by
    ext q
    simp [finalTransfer,←mul_div_assoc,Finset.mul_sum,mul_left_comm]

def fullTrialLinear : RowArray →ₗ[ℝ] RowArray :=
  LinearMap.id - normalizeLin.comp (prefixLin.comp displaceLin) -
    normalizeLin.comp (boundaryLin.comp displaceLin) -
    frozenMap.toLinearMap.comp (injectLin.comp (frozenLeft.toLinearMap.comp
      ((LinearMap.proj (R:=ℝ) (φ:=fun _ : Fin 677 => ProfilePoint) 0).comp displaceLin))) -
    fourTransferLin.comp ((sourceLin finalBlock (fun j => (fourArc j).castSucc)
      (fun j => (fourArc j).succ)).comp displaceLin)

theorem fullTrialLinear_apply (d : RowArray) : fullTrialLinear d=fullTrialDefect d := by
  funext q
  change _ = d q-partialTrial 208 (displacement d) q / (rowWeight q:ℝ) - _ - _ - _
  rw [all_trial]
  simp only [fullTrialLinear,LinearMap.sub_apply,LinearMap.id_apply,LinearMap.coe_comp,
    Function.comp_apply,normalizeLin,displaceLin,LinearMap.coe_mk,AddHom.coe_mk,
    prefixLin,LinearMap.add_apply,sourceLin,boundaryLin,injectLin,fourTransferLin,
    ContinuousLinearMap.coe_coe,Pi.sub_apply,Pi.add_apply]
  simp only [prefixTrial,TransitionMatching.prefixTrial,FrozenMatching.trialAction,
    TransitionMatching.trialAction,trial,scaledBoundaryTrial,fourTrial,Pi.add_apply,
    LinearMap.proj_apply]
  unfold FrozenMatching.trialAction TransitionMatching.trialAction PhysicalMatching.trial
  congr 1

private theorem linear_row_norm (F : RowArray →ₗ[ℝ] RowArray) {α : ℝ}
    (rows : ∀ q : Row, ∑ j : Row, |F (Pi.single j 1) q| ≤ α) (d : RowArray) :
    ‖F d‖ ≤ α*‖d‖ := by
  have ha : 0≤α := (Finset.sum_nonneg (fun _ _ => abs_nonneg _)).trans (rows 0)
  apply (pi_norm_le_iff_of_nonneg (mul_nonneg ha (norm_nonneg d))).mpr
  have unit : d = ∑ j : Row, d j • (Pi.single j 1 : RowArray) := by
    ext k
    simp [Finset.sum_apply,Pi.single_apply,mul_ite]
  intro q
  change |F d q| ≤ _
  have coord : F d q = ∑ j : Row, d j * F (Pi.single j 1) q := by
    conv_lhs => rw [unit]
    simp [Finset.sum_apply]
  rw [coord]
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  calc
    _ ≤ ∑ j : Row, |F (Pi.single j 1) q| * ‖d‖ := by
      apply Finset.sum_le_sum
      intro j _
      rw [abs_mul,mul_comm]
      exact mul_le_mul_of_nonneg_left (norm_le_pi_norm d j) (abs_nonneg _)
    _ = _ := Finset.sum_mul .. |>.symm
    _ ≤ _ := mul_le_mul_of_nonneg_right (rows q) (norm_nonneg _)

theorem frozen_row_norm {α : ℝ}
    (rows : ∀ q : Row, ∑ j : Row, |fullTrialDefect (Pi.single j 1) q| ≤ α) (d : RowArray) :
    ‖fullTrialDefect d‖ ≤ α*‖d‖ := by
  simpa only [fullTrialLinear_apply] using
    linear_row_norm fullTrialLinear (fun q => by simpa only [fullTrialLinear_apply] using rows q) d

#print axioms fullTrialLinear_apply
#print axioms frozen_row_norm
end HopfSpec.MixedReport
