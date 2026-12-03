import Round2zBranch

noncomputable section
namespace HopfSpec.MixedReport.Parametric
open LeftArc.WeightedBatch
open scoped ContDiff

/-- The archived centers and row radii are fixed throughout the local parameter chart. -/
theorem nodes_joint_smooth :
    ContDiff ℝ ∞ (fun p : Domain => nodes p.2) := by
  apply contDiff_pi.mpr
  intro i
  apply contDiff_pi.mpr
  intro k
  simp only [nodes,displacement,Pi.add_apply]
  exact contDiff_const.add (contDiff_const.mul
    ((contDiff_apply ℝ ℝ (nodeRow i k)).comp contDiff_snd))

/-- These two terminal equations do not require regularity of any endpoint flow. -/
theorem closure_joint_smooth :
    ContDiff ℝ ∞ (fun p : Domain => closureRows p.2) := by
  have coord (i : Fin 677) (k : Fin 4) : ContDiff ℝ ∞ (fun p : Domain => nodes p.2 i k) :=
    contDiff_pi.mp (contDiff_pi.mp nodes_joint_smooth i) k
  have phase : ContDiff ℝ ∞ (fun p : Domain => QuadraticZeroSection.phaseResidual (nodes p.2 672)) :=
    (contDiff_const.add (coord 672 0)).sub contDiff_const
  have cold : ContDiff ℝ ∞ (fun p : Domain => coldError (nodes p.2 676)) :=
    ((coord 676 2).add (coord 676 3)).sub contDiff_const
  apply contDiff_pi.mpr
  intro q
  simp only [closureRows,Pi.add_apply,Pi.single_apply]
  split_ifs <;> apply ContDiff.add <;> first | exact phase | exact cold | exact contDiff_const

theorem system_of_graph_strict (b : ℝ → SaddleBlocks)
    (X : ℝ → ℝ → CutoffPoint → ProfilePoint) (H : ℝ → SegmentEndpoints)
    (u : Domain) {D : Domain →L[ℝ] RowArray}
    (raw : HasStrictFDerivAt (fun p : Domain => graphAndJumps (b p.1) (X p.1) (H p.1) p.2) D u) :
    HasStrictFDerivAt (fun p : Domain => systemResidual (b p.1) (X p.1) (H p.1) p.2)
      (D + fderiv ℝ (fun p : Domain => closureRows p.2) u) u :=
  raw.add (closure_joint_smooth.hasStrictFDerivAt (by simp))

/-- Applying the fixed preconditioner introduces no extra parameter derivative. -/
theorem frozen_of_system_strict (R : Domain → RowArray) (u : Domain)
    {D : Domain →L[ℝ] RowArray} (h : HasStrictFDerivAt R D u) :
    HasStrictFDerivAt (fun p => frozenMap (R p)) (frozenMap.comp D) u :=
  frozenMap.hasStrictFDerivAt.comp u h

end HopfSpec.MixedReport.Parametric
