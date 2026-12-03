import Round2zJoint
import Round2zComparison
import Round2zBranch
import Round2yPhysical

open Filter Set Metric
open scoped Topology ContDiff NNReal
namespace HopfSpec

/-- A common ball in parameter and state space controls trajectories at different rates,
including those crossing the ignition threshold. -/
theorem local_parameter_comparison {a : ℝ} {x : ProfilePoint} (ha : 0<a) (hx : 0<x 0) :
    ∃ K : ℝ≥0, ∃ R : ℝ, 0<R ∧ ∀ {b c l r : ℝ} {u v : ℝ → ProfilePoint},
      solvesOn (fun _ => profileField b) u l r →
      solvesOn (fun _ => profileField c) v l r →
      (∀ t ∈ Ico l r, (b,u t) ∈ ball (a,x) R) →
      (∀ t ∈ Ico l r, (c,v t) ∈ ball (a,x) R) →
      ∀ t ∈ Icc l r, dist (u t) (v t) ≤
        max (dist b c) (dist (u l) (v l)) * Real.exp (K * (t-l)) := by
  have sm : ContDiffAt ℝ 1 (fun p : ℝ × ProfilePoint => ((0:ℝ),profileField p.1 p.2)) (a,x) :=
    contDiffAt_const.prodMk ((profileField_joint_smooth ha hx).of_le (by norm_cast))
  obtain ⟨K,S,hS,lip⟩ := sm.exists_lipschitzOnWith
  obtain ⟨R,hR,sub⟩ := Metric.mem_nhds_iff.mp hS
  exact ⟨K,R,hR,fun hu hv su sv t ht => compare_parameter_paths (lip.mono sub) hu hv su sv t ht⟩

end HopfSpec

namespace HopfSpec.MixedReport.FrozenRows
open LeftArc.WeightedBatch LeftFrame Parametric

/-- The certified base point supplies the vertical inverse for every differentiable
extension that agrees with its matching maps on the base slice. -/
theorem base_matching_continuation
    (rows : ∀ q : Row, q≠0 → q≠1 → q≠677 → q≠2706 → (∑ j : Row, |coeff q j|)≤1/25) :
    ∃ b₀ X₀ z, Frame b₀ X₀ ∧ z ∈ ball (0:RowArray) 1 ∧
      systemConditions b₀ X₀ (recenteredEndpoints physicalEndpoints) z ∧
      ∀ (b : ℝ → SaddleBlocks) (X : ℝ → ℝ → CutoffPoint → ProfilePoint) (H : ℝ → SegmentEndpoints),
        b leftParam=b₀ → X leftParam=X₀ → H leftParam=physicalEndpoints →
        ∀ D : Domain →L[ℝ] RowArray, HasStrictFDerivAt (fun p : Domain =>
          systemResidual (b p.1) (X p.1) (recenteredEndpoints (H p.1)) p.2) D (leftParam,z) →
        ∃ g : ℝ → RowArray, g leftParam=z ∧ ContinuousAt g leftParam ∧
          (∀ᶠ s in 𝓝 leftParam, systemConditions (b s) (X s) (recenteredEndpoints (H s)) (g s)) ∧
          (∀ᶠ p : Domain in 𝓝 (leftParam,z), systemConditions (b p.1) (X p.1)
            (recenteredEndpoints (H p.1)) p.2 → p.2=g p.1) := by
  obtain ⟨b₀,X₀,z,W,frame,inside,root,regular,_⟩ := orbit_after_677 VerifiedTail.next164 rows
  refine ⟨b₀,X₀,z,frame,inside,root,?_⟩
  intro b X H hb hX hH D hs
  exact matching_branch b X H leftParam z (by simpa only [hb,hX,hH] using root) hs
    (by simpa only [hb,hX,hH] using regular)

end HopfSpec.MixedReport.FrozenRows
