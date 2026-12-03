import Round2nFrozenLeft

noncomputable section
namespace HopfSpec.MixedReport.Parametric
open LeftFrame

/-- The two graph equations retain the parameter dependence of both the free
labels and the physical trace at the burnt boundary. -/
theorem graph_rows_joint_strict (b : ℝ → SaddleBlocks) (X : ℝ → ℝ → CutoffPoint → ProfilePoint)
    (L : ProfilePoint →L[ℝ] CutoffPoint) (a : ℝ) (x : ProfilePoint)
    {A : (ℝ × ProfilePoint) →L[ℝ] CutoffPoint}
    {B : (ℝ × CutoffPoint) →L[ℝ] ProfilePoint}
    (hf : HasStrictFDerivAt (fun p : ℝ × ProfilePoint => free (b p.1) p.2) A (a,x))
    (ht : HasStrictFDerivAt (fun q : ℝ × CutoffPoint => trace (b q.1) (X q.1) q.2)
      B (a,free (b a) x)) :
    ∃ D : (ℝ × ProfilePoint) →L[ℝ] CutoffPoint, HasStrictFDerivAt (fun p : ℝ × ProfilePoint => graphRows (b p.1) (X p.1) L p.2)
      D (a,x) := by
  have input := (ContinuousLinearMap.fst ℝ ℝ ProfilePoint).hasStrictFDerivAt (x := (a,x))
  have state := (ContinuousLinearMap.snd ℝ ℝ ProfilePoint).hasStrictFDerivAt (x := (a,x))
  exact ⟨_, L.hasStrictFDerivAt.comp (a,x) (state.sub (ht.comp (a,x) (input.prodMk hf)))⟩

end HopfSpec.MixedReport.Parametric

