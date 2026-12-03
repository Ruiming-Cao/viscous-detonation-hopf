import Round2acAugment
import Round2acFlow

noncomputable section
open Set Filter
open scoped Topology ContDiff
namespace HopfSpec.ParamQuarter

/-- Variation of the physical trajectory in a direction simultaneously changing parameter
and state. The first coordinate of every tangent is exactly its initial parameter change. -/
theorem true_variation {G : Aug → Aug} {p : ℝ → Aug} {V : ℝ → Aug →L[ℝ] Aug}
    (v0 : V 0=ContinuousLinearMap.id ℝ Aug)
    (jet : ∀ h, solvesOn (fun t z => fderiv ℝ G (p t) z) (fun t => V t h) 0 (1/4))
    (agree : ∀ t∈ParamFlow.Quarter, G =ᶠ[𝓝 (p t)] augmented)
    (mem : ∀ t∈ParamFlow.Quarter, p t∈domain) (h : Aug) :
    (∀ t∈ParamFlow.Quarter, (V t h).1=h.1) ∧
    ∀ t∈ParamFlow.Quarter, HasDerivWithinAt (fun s => (V s h).2)
      (fderiv ℝ (fun q : Aug => field q.1 q.2) (p t) (h.1,(V t h).2)) ParamFlow.Quarter t := by
  let F (q : Aug) := field q.1 q.2
  have dG t (ht : t∈ParamFlow.Quarter) :
      fderiv ℝ G (p t)=(0 : Aug→L[ℝ] ℝ).prod (fderiv ℝ F (p t)) := by
    have df : DifferentiableAt ℝ F (p t) :=
      ((augmented_smooth (p t) (mem t ht)).differentiableAt (by simp)).snd
    rw [(agree t ht).fderiv_eq]
    exact ((hasFDerivAt_const (0:ℝ) (p t)).prodMk df.hasFDerivAt).fderiv
  have tang t (ht : t∈ParamFlow.Quarter) := jet h t ht
  have fst t (ht : t∈ParamFlow.Quarter) : HasDerivWithinAt (fun s => (V s h).1) 0 ParamFlow.Quarter t := by
    have d := tang t ht
    dsimp only at d
    rw [dG t ht] at d
    exact (ContinuousLinearMap.fst ℝ ℝ ProfilePoint).hasFDerivAt.comp_hasDerivWithinAt t d
  have eq0 := constant_of_has_deriv_right_zero (fun t ht => (fst t ht).continuousWithinAt)
    (fun t ht => (fst t (Ico_subset_Icc_self ht)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem ht))
  have eq (t) (ht : t∈ParamFlow.Quarter) : (V t h).1=h.1 := by simpa [v0] using eq0 t ht
  refine ⟨eq,?_⟩
  intro t ht
  rw [←eq t ht,Prod.mk.eta]
  have d := tang t ht
  dsimp only at d
  rw [dG t ht] at d
  exact (ContinuousLinearMap.snd ℝ ℝ ProfilePoint).hasFDerivAt.comp_hasDerivWithinAt t d

#print axioms true_variation
end HopfSpec.ParamQuarter
