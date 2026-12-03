import Round2jResult

noncomputable section
namespace HopfSpec.MixedReport
open PhysicalMatching FrozenMatching LeftArc.WeightedBatch Set Metric
open private select_deriv from Round2jPrefix
open private early_src from Round2hReuse464

private theorem boxes_convex : Convex ℝ {p : NodeArray | oldBoxes p ∧ tailBoxes p} := by
  intro x hx y hy a b ha hb hab
  have cell (j : Fin 677) (c : ProfilePoint) {r : ℝ} (h : ‖x j-c‖ ≤ r) (k : ‖y j-c‖ ≤ r) :
      ‖(a • x+b • y) j-c‖ ≤ r := by
    have h' : x j ∈ closedBall c r := by simpa only [mem_closedBall,dist_eq_norm] using h
    have k' : y j ∈ closedBall c r := by simpa only [mem_closedBall,dist_eq_norm] using k
    exact (show dist (a • x j+b • y j) c ≤ r from (convex_closedBall c r) h' k' ha hb hab)
  exact ⟨⟨fun i => cell _ _ (hx.1.1 i) (hy.1.1 i),
           fun i => cell _ _ (hx.1.2 i) (hy.1.2 i)⟩,
         fun i => cell _ _ (hx.2 i) (hy.2 i)⟩

private theorem partial_diff (n : ℕ) {p : NodeArray} (hp : oldBoxes p) (ht : tailBoxes p) :
    DifferentiableAt ℝ (partialJumps n) p := by
  have qbox : QuadraticMatching.inBoxes p := by
    intro i
    have h := ht (i.castAdd 208)
    unfold wholeBox at h
    rw [early_src,(QuadraticMatching.archived_on_centers i).1] at h
    exact h
  exact (actual464.2 p hp qbox).1.add
    (select_deriv n (fun i => (endpoint_regular i (ht i)).hasFDerivAt)).differentiableAt

/-- A finite displacement between two admissible node arrays, measured in node weights. -/
theorem partial_secant {n : ℕ} (hd : ∀ i, activeArc n i → derivativeAt i)
    (p v : NodeArray) (hv : unitDirections v) {s : ℝ} (hs : 0 ≤ s)
    (hp : oldBoxes p ∧ tailBoxes p) (hy : oldBoxes (p+s • v) ∧ tailBoxes (p+s • v)) (q : Row) :
    |partialJumps n (p+s • v) q - partialJumps n p q - s*partialTrial n v q| / (rowWeight q : ℝ)
      ≤ s*(103422 / 10^6) := by
  let path (t : ℝ) := p+t • (s • v)
  have mem {t : ℝ} (ht : t ∈ Icc 0 1) : oldBoxes (path t) ∧ tailBoxes (path t) := by
    have h := boxes_convex hp hy (sub_nonneg.mpr ht.2) ht.1 (by ring : 1-t+t=1)
    have eqn : (1-t) • p+t • (p+s • v)=path t := by
      simp only [path,sub_smul,one_smul,smul_add]; abel
    exact eqn ▸ h
  let g (t : ℝ) := partialJumps n (path t) q - t*(s*partialTrial n v q)
  let d (t : ℝ) := s*(fderiv ℝ (partialJumps n) (path t) v q-partialTrial n v q)
  have deriv (t : ℝ) (ht : t ∈ Icc 0 1) : HasDerivWithinAt g (d t) (Icc 0 1) t := by
    have dp : HasDerivAt path (s • v) t := by
      simpa [path] using (((hasDerivAt_id t).smul_const (s • v)).const_add p)
    have dj := (partial_diff n (mem ht).1 (mem ht).2).hasFDerivAt.comp_hasDerivAt t dp
    have dq := (ContinuousLinearMap.proj q : (Row → ℝ) →L[ℝ] ℝ).hasFDerivAt.comp_hasDerivAt t dj
    simpa only [g,d,Function.comp_def,ContinuousLinearMap.proj_apply,map_smul,Pi.smul_apply,
      smul_eq_mul,mul_sub,one_mul,id_eq] using
        (dq.sub ((hasDerivAt_id t).mul_const (s*partialTrial n v q))).hasDerivWithinAt (s:=Icc 0 1)
  have w : 0 < (rowWeight q : ℝ) := Rat.cast_pos.mpr (rowWeight_pos q)
  have bd (t : ℝ) (ht : t ∈ Icc 0 1) : ‖d t‖ ≤ s*(103422/10^6)*(rowWeight q:ℝ) := by
    simp only [Real.norm_eq_abs,d,abs_mul,abs_of_nonneg hs,mul_assoc]
    exact mul_le_mul_of_nonneg_left ((div_le_iff₀ w).mp
      (partial_derivative hd (mem ht).1 (mem ht).2 v hv q)) hs
  have h := (convex_Icc (0:ℝ) 1).norm_image_sub_le_of_norm_hasDerivWithin_le deriv bd
    (left_mem_Icc.mpr zero_le_one) (right_mem_Icc.mpr zero_le_one)
  apply (div_le_iff₀ w).mpr
  simpa [g,path,Real.norm_eq_abs,sub_right_comm] using h

#print axioms partial_secant
end HopfSpec.MixedReport
