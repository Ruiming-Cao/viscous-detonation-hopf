import Round2aaNodes

noncomputable section
namespace HopfSpec.MixedReport.Parametric
open LeftFrame LeftArc.WeightedBatch

theorem graph_jumps_strict
    (b : ℝ → SaddleBlocks) (X : ℝ → ℝ → CutoffPoint → ProfilePoint)
    (H : ℝ → SegmentEndpoints) (a : ℝ) (z : RowArray)
    (left : ∃ L, HasStrictFDerivAt (𝕜 := ℝ) (fun p : ℝ × ProfilePoint =>
      graphRows (b p.1) (X p.1) frozenLeft p.2) L (a,nodes z 0))
    (ends : ∀ i : Fin 676, ∃ L, HasStrictFDerivAt (𝕜 := ℝ)
      (fun p : ℝ × ProfilePoint => H p.1 i p.2) L (a,nodes z i.castSucc)) :
    ∃ D, HasStrictFDerivAt (𝕜 := ℝ) (fun p : Domain =>
      graphAndJumps (b p.1) (X p.1) (H p.1) p.2) D (a,z) := by
  have row (q : Row) : ∃ d, HasStrictFDerivAt (𝕜 := ℝ) (fun p : Domain =>
      graphAndJumps (b p.1) (X p.1) (H p.1) p.2 q) d (a,z) := by
    by_cases h₀ : q.val < 2
    · simp only [graphAndJumps,dif_pos h₀]
      obtain ⟨_,hg⟩ := left
      exact ⟨_, (hasStrictFDerivAt_apply (𝕜 := ℝ) (⟨q.val,h₀⟩ : Fin 2) _).comp (a,z)
        (hg.comp (a,z) (node_pair_strict 0 (a,z)))⟩
    · by_cases h₁ : q.val < 2706
      · let i : Fin 676 := ⟨(q.val-2)/4,by omega⟩
        let k : Fin 4 := ⟨(q.val-2)%4,by omega⟩
        obtain ⟨_,hH⟩ := ends i
        simp only [graphAndJumps,dif_neg h₀,dif_pos h₁]
        exact ⟨_, (hasStrictFDerivAt_apply (𝕜 := ℝ) k _).comp (a,z)
          ((hH.comp (a,z) (node_pair_strict i.castSucc (a,z))).sub (node_strict i.succ (a,z)))⟩
      · simp only [graphAndJumps,dif_neg h₀,dif_neg h₁]
        exact ⟨_,hasStrictFDerivAt_const _ _⟩
  choose d hd using row
  exact ⟨_,hasStrictFDerivAt_pi.mpr hd⟩

theorem graph_recentered_strict
    (b : ℝ → SaddleBlocks) (X : ℝ → ℝ → CutoffPoint → ProfilePoint)
    (H : ℝ → SegmentEndpoints) (a : ℝ) (z : RowArray)
    (left : ∃ L, HasStrictFDerivAt (𝕜 := ℝ) (fun p : ℝ × ProfilePoint =>
      graphRows (b p.1) (X p.1) frozenLeft p.2) L (a,nodes z 0))
    (ends : ∀ i : Fin 676, ∃ L, HasStrictFDerivAt (𝕜 := ℝ)
      (fun p : ℝ × ProfilePoint => H p.1 i p.2) L (a,nodes z i.castSucc)) :
    ∃ D, HasStrictFDerivAt (𝕜 := ℝ) (fun p : Domain =>
      graphAndJumps (b p.1) (X p.1) (recenteredEndpoints (H p.1)) p.2) D (a,z) := by
  apply graph_jumps_strict b X (fun s => recenteredEndpoints (H s)) a z left
  intro i
  obtain ⟨D,h⟩ := ends i
  exact ⟨D,recentered_strict H i h⟩

#print axioms graph_jumps_strict
#print axioms graph_recentered_strict
end HopfSpec.MixedReport.Parametric

