import HopfSpec.BurntTraceDerivative
noncomputable section
open Set Filter Metric MeasureTheory Asymptotics
open scoped Topology NNReal
namespace HopfSpec

/-- A mixed finite-difference estimate extends the derivative across the null
set left by Rademacher's theorem. Everything is local in the open set U. -/
theorem trace_regularity_of_increments {G : (Fin 2 → ℝ) → ProfilePoint}
    {U : Set (Fin 2 → ℝ)} (op : IsOpen U) {M : ℝ≥0} (lip : LipschitzOnWith 2 G U)
    (mixed : ∀ p ∈ U, ∀ q ∈ U, ∀ h, p+h ∈ U → q+h ∈ U →
      ‖(G (p+h)-G p)-(G (q+h)-G q)‖ ≤ (M:ℝ)*dist p q*‖h‖) :
    (∀ p ∈ U, HasFDerivAt G (fderiv ℝ G p) p ∧ ‖fderiv ℝ G p‖ ≤ 2) ∧
    LipschitzOnWith M (fderiv ℝ G) U := by
  let good := {p | p ∈ U → DifferentiableAt ℝ G p}
  have dense : Dense good := by
    apply MeasureTheory.Measure.dense_of_ae (μ := volume)
    filter_upwards [lip.ae_differentiableWithinAt_of_mem (μ := volume)] with q hq
    exact fun h => (hq h).differentiableAt (op.mem_nhds h)
  have shift (p) (hp : p ∈ U) : ∀ᶠ h in 𝓝 (0 : Fin 2 → ℝ), p+h ∈ U := by
    have t : Tendsto (fun h : Fin 2 → ℝ => p+h) (𝓝 0) (𝓝 p) := by
      simpa using (tendsto_const_nhds (x := p)).add (tendsto_id (x := 𝓝 (0 : Fin 2 → ℝ)))
    exact t (op.mem_nhds hp)
  have allDiff p (hp : p ∈ U) : DifferentiableAt ℝ G p := by
    have freq := (mem_closure_iff_frequently.mp (dense p)).and_eventually (op.mem_nhds hp)
    obtain ⟨q,hq,tq⟩ := mem_closure_iff_seq_limit.mp
      (show p ∈ closure (good ∩ U) from mem_closure_iff_frequently.mpr freq)
    let A (n : ℕ) := fderiv ℝ G (q n)
    have bA n : A n ∈ closedBall 0 2 := mem_closedBall_zero_iff.mpr
      (norm_fderiv_le_of_lipschitzOn ℝ (op.mem_nhds (hq n).2) lip)
    obtain ⟨D,_,φ,hφ,tD⟩ := (isCompact_closedBall _ _).tendsto_subseq bA
    refine ⟨D,hasFDerivAt_iff_isLittleO_nhds_zero.mpr (isLittleO_iff.mpr ?_)⟩
    intro ε he
    have tp := tq.comp hφ.tendsto_atTop
    have tn : Tendsto (fun n => (M:ℝ)*dist p (q (φ n)) + ‖(A (φ n))-D‖) atTop (𝓝 0) := by
      simpa using ((tendsto_const_nhds (x := (M:ℝ))).mul
        ((tendsto_const_nhds (x := p)).dist tp) |>.add (tD.sub (tendsto_const_nhds (x := D))).norm)
    have ev : ∀ᶠ n in atTop, (M:ℝ)*dist p (q (φ n)) + ‖A (φ n)-D‖ < ε/2 :=
      tn (Iio_mem_nhds (by positivity))
    obtain ⟨n,hn⟩ := ev.exists
    let y := q (φ n)
    have dy := ((hq (φ n)).1 (hq (φ n)).2).hasFDerivAt
    have dy' := isLittleO_iff.mp (hasFDerivAt_iff_isLittleO_nhds_zero.mp dy)
      (show 0 < ε/2 by positivity)
    filter_upwards [dy',shift p hp,shift y (hq (φ n)).2] with h hh hp' hy'
    have hm := mixed p hp y (hq (φ n)).2 h hp' hy'
    have hd := (A (φ n)-D).le_opNorm h
    have eqn : G (p+h)-G p-D h =
        ((G (p+h)-G p)-(G (y+h)-G y))+(G (y+h)-G y-A (φ n) h)+(A (φ n)-D) h := by
      simp only [ContinuousLinearMap.sub_apply]; abel
    rw [eqn]
    refine (norm_add_le _ _).trans ((add_le_add_right (norm_add_le _ _) _).trans ?_)
    change ‖G (y+h)-G y-A (φ n) h‖ ≤ ε/2*‖h‖ at hh
    change (M:ℝ)*dist p y+‖A (φ n)-D‖ < ε/2 at hn
    linarith only [hm,hh,hd,mul_le_mul_of_nonneg_right hn.le (norm_nonneg h)]
  refine ⟨fun p hp => ⟨(allDiff p hp).hasFDerivAt,norm_fderiv_le_of_lipschitzOn ℝ (op.mem_nhds hp) lip⟩,?_⟩
  apply LipschitzOnWith.of_dist_le_mul
  intro p hp q hq
  let inc (p : Fin 2 → ℝ) (h : Fin 2 → ℝ) := G (p+h)-G p
  have di p (h : p ∈ U) : HasFDerivAt (inc p) (fderiv ℝ G p) 0 := by
    have e : HasFDerivAt G (fderiv ℝ G p) (p+0) := by simpa using (allDiff p h).hasFDerivAt
    have d := (e.comp 0 ((hasFDerivAt_id (0 : Fin 2 → ℝ)).const_add p)).sub_const (G p)
    simpa [inc,Function.comp_def] using d
  rw [dist_eq_norm]
  apply ((di p hp).sub (di q hq)).le_of_lip' (mul_nonneg M.coe_nonneg dist_nonneg)
  filter_upwards [shift p hp,shift q hq] with h hp' hq'
  simpa [inc,dist_eq_norm] using mixed p hp q hq h hp' hq'

end HopfSpec
