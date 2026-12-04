import Round2acPhysical

noncomputable section
open Set Filter Metric
open scoped Topology BoundedContinuousFunction
namespace HopfSpec.MixedReport.Parametric
open LeftFrame ParamModes

/-- Every accepted exact choice agrees with the Lipschitz selection on the label ball. -/
theorem exact_path_bound {a : ℝ} (ha : a ∈ Icc leftParam rightParam) {b X}
    (hx : ExactTailCoordinates a b X) {p : CutoffPoint} (hp : ‖p‖ < burntRadius/4)
    {t : ℝ} (ht : 0≤t) : ‖X t p‖ ≤ 2*‖p‖ := by
  obtain ⟨c,G,_,hm,hg,hzero,inc⟩ := burnt_path_increments ha
  have eq := blocks_matrix_injective (hm.trans hx.1.symm)
  subst c
  have gc : ExactTailCoordinates a b G := ⟨hm,hg⟩
  have fit : 2*‖p‖ ≤ burntRadius := by linarith [show 0≤burntRadius by norm_num [burntRadius]]
  rw [exact_tail_unique ha hx gc fit ht]
  have lip := (inc t ht).1.dist_le_mul p (mem_ball_zero_iff.mpr hp) 0
    (show 0∈ball (0:CutoffPoint) (burntRadius/4) by simp [burntRadius])
  simpa [hzero t ht] using lip

theorem base_label_margin {b X} (fr : Frame b X) {z : RowArray} (hz : z∈closedBall 0 1) :
    ‖free b (nodes z 0)‖ < burntRadius/5 := by
  have h := mem_ball_zero_iff.mp ((enlarged_labels_fit fr.1.1 (first_node_left_labels fr.1.1 hz)).1)
  convert h using 1
  norm_num [burntRadius,radius]

/-- The real negative half-orbit has a bounded-continuous extension under t ↦ max t 0.
The sup-norm margin is uniform in time and independent of the matching row certificate. -/
theorem base_bounded_path {b X} (fr : Frame b X) {z : RowArray} (hz : z∈closedBall 0 1) :
    let p := free b (nodes z 0)
    ∃ u : ℝ →ᵇ ProfilePoint, (∀ t, u t=X (max t 0) p) ∧ ‖u‖ < (2/5:ℝ)*burntRadius ∧
      ∀ t≥0, HasDerivWithinAt u (-(modalPart b.speeds (u t) +
        chartResidual leftParam (b.chart burntScale_pos.ne') b.speeds (u t))) (Ici 0) t := by
  let p := free b (nodes z 0)
  have pm : ‖p‖ < burntRadius/5 := base_label_margin fr hz
  have rpos : 0<burntRadius := by norm_num [burntRadius]
  have pb : ‖p‖<burntRadius/4 := by linarith
  obtain ⟨w,hw,proj⟩ := (fr.1.2 p (by linarith)).1
  have der t (ht : 0≤t) : HasDerivWithinAt (fun s => X s p) (-(modalPart b.speeds (X t p)+
      chartResidual leftParam (b.chart burntScale_pos.ne') b.speeds (X t p))) (Ici 0) t := by
    have h := reversed_modal_eqn (b:=b) hw ht
    simpa only [proj] using h
  have cc : Continuous (fun s : ℝ => X (max s 0) p) :=
    (show ContinuousOn (fun t => X t p) (Ici 0) from fun t ht => (der t ht).continuousWithinAt).comp_continuous
      (continuous_id.max continuous_const) (fun t => le_max_right t 0)
  have bound t := exact_path_bound base_mem fr.1 pb (le_max_right t 0)
  let u := BoundedContinuousFunction.ofNormedAddCommGroup _ cc (2*‖p‖) bound
  have ev t : u t = X (max t 0) p := rfl
  refine ⟨u,ev,((BoundedContinuousFunction.norm_le (by positivity : 0≤2*‖p‖)).mpr bound).trans_lt
    (by linarith),?_⟩
  intro t ht
  rw [ev,max_eq_left ht]
  exact (der t ht).congr_of_mem (fun s hs => by rw [ev,max_eq_left hs]) ht

#print axioms exact_path_bound
#print axioms base_label_margin
#print axioms base_bounded_path
end HopfSpec.MixedReport.Parametric
