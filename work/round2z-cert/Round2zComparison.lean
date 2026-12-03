import HopfSpec.IgnitionPassage
import Mathlib.Analysis.Calculus.ContDiff.RCLike

open Set Filter Metric
open scoped Topology ContDiff NNReal
namespace HopfSpec

/-- Comparison on one common tube, retaining the change of activation parameter. -/
theorem compare_parameter_paths {S : Set (ℝ × ProfilePoint)} {K : ℝ≥0}
    (lip : LipschitzOnWith K (fun p : ℝ × ProfilePoint => ((0:ℝ), profileField p.1 p.2)) S)
    {a b l r : ℝ} {u v : ℝ → ProfilePoint}
    (hu : solvesOn (fun _ => profileField a) u l r)
    (hv : solvesOn (fun _ => profileField b) v l r)
    (su : ∀ t ∈ Ico l r, (a,u t) ∈ S) (sv : ∀ t ∈ Ico l r, (b,v t) ∈ S)
    (t : ℝ) (ht : t ∈ Icc l r) :
    dist (u t) (v t) ≤ max (dist a b) (dist (u l) (v l)) * Real.exp (K * (t-l)) := by
  let F (p : ℝ × ProfilePoint) := ((0:ℝ),profileField p.1 p.2)
  have aug {c : ℝ} {w : ℝ → ProfilePoint} (hw : solvesOn (fun _ => profileField c) w l r)
      (s : ℝ) (hs : s ∈ Icc l r) :
      HasDerivWithinAt (fun x => (c,w x)) (F (c,w s)) (Icc l r) s :=
    (hasDerivWithinAt_const s (Icc l r) c).prodMk (hw s hs)
  have h := dist_le_of_trajectories_ODE_of_mem (v := fun _ => F) (s := fun _ => S)
    (fun _ _ => lip) (fun s hs => (aug hu s hs).continuousWithinAt)
    (fun s hs => (aug hu s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
    su (fun s hs => (aug hv s hs).continuousWithinAt)
    (fun s hs => (aug hv s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
    sv (le_refl _) t ht
  exact (le_max_right _ _).trans h

end HopfSpec
