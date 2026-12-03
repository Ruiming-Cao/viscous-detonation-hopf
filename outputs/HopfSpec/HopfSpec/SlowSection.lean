import HopfSpec.SectionArchive
import HopfSpec.SectionTangent

noncomputable section
open Set Metric
open scoped NNReal Interval
namespace HopfSpec

private def slowAxis : CutoffPoint := ![0,1]

/-- Both formulas solve the same frozen linear equation with the same entrance data. -/
theorem first_reference_eq_predictor {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam)
    (v : CutoffPoint) {s : ℝ} (hs : s ∈ unitSegment) :
    firstBlockReference b s v=modalPredictor b v s := by
  have left := firstBlockReference_deriv hm v
  have right := modal_predictor_ode hm v
  have eq0 : firstBlockReference b 0 v=modalPredictor b v 0 := by
    rw [modal_predictor_initial]; simp [firstBlockReference]
  exact ODE_solution_unique_of_mem_Icc_right (v := fun _ (x : ProfilePoint) => baseMatrix x)
    (s := fun _ => univ) (fun _ _ => baseMatrix.lipschitz.lipschitzOnWith)
    (fun u _ => (left u).continuousAt.continuousWithinAt) (fun u _ => (left u).hasDerivWithinAt)
    (fun _ _ => mem_univ _) (fun u _ => (right u).continuousAt.continuousWithinAt)
    (fun u _ => (right u).hasDerivWithinAt) (fun _ _ => mem_univ _) eq0 hs

private theorem slow_reference_size (d : FirstJoinData) :
    ‖firstBlockReference d.modes 1 slowAxis‖ ≤ 1/10 := by
  let b := d.modes
  have hm : b.matrix=burntJacobian leftParam := d.graph.1
  have a := fast_slow_coefficient hm
  have beta : |fastPlus b| ≤ 12/10^8 := abs_le.mpr ⟨a.1,by linarith only [a.2]⟩
  have er : Real.exp b.rp ≤ 55 := (Real.exp_le_exp.mpr (base_mode_separation hm).2.2.2.1).trans
    (expCheck_sound (I := NonemptyInterval.pure 4) (J := ⟨(0,55),by decide⟩)
      (m := 8) (n := 8) (by decide +kernel) (x := (4:ℝ)) ⟨by norm_num,by norm_num⟩).2
  have gas := (tangent_weight_bounds (gasVector b)).1.trans (weighted_gas_bound hm)
  rw [first_reference_eq_predictor hm _ (show (1:ℝ) ∈ unitSegment from ⟨zero_le_one,le_rfl⟩)]
  change ‖modalPredictor b slowAxis 1‖ ≤ _
  have input : fastInput b slowAxis=fastPlus b := by simp [fastInput,slowAxis]
  simp only [modalPredictor,input,mul_one,show slowAxis 1=1 from rfl]
  refine (norm_add_le _ _).trans ?_
  simp only [norm_smul,Real.norm_eq_abs,abs_mul,abs_of_pos (Real.exp_pos _)]
  exact (add_le_add (mul_le_mul (mul_le_mul (base_fast_gain hm) beta (abs_nonneg _) (by norm_num)) gas
    (norm_nonneg _) (by norm_num)) (mul_le_mul er (base_fuel_vector_bound hm) (norm_nonneg _) (by norm_num))).trans (by norm_num)

theorem slow_section_derivative (d : FirstJoinData) (cert : UpstreamControl d)
    {t z : ℝ} (ht : t ∈ fastFiber 0) (hz : z ∈ fastFiber 1) :
    let f := fun s => sectionFast d s t
    DifferentiableAt ℝ f z ∧ |deriv f z| ≤ (11/1000)*(Real.exp d.modes.gp)^4 := by
  let p : CutoffPoint := ![t,z]
  let b := d.modes
  let G := Real.exp b.gp
  let h := fderiv ℝ (d.left 1) p slowAxis
  let v := Real.exp (-b.gp) • h
  let P := fastPhysical b
  have hp : p ∈ closedBall blockCenter blockWidth := fast_fiber_box.mpr ⟨ht,hz⟩
  have n : ‖slowAxis‖ ≤ 1 := by
    apply (pi_norm_le_iff_of_nonneg zero_le_one).mpr; intro i; fin_cases i <;> norm_num [slowAxis,Real.norm_eq_abs]
  have eh : ‖h-firstBlockReference b 1 slowAxis‖ ≤ 11 :=
    ((fderiv ℝ (d.left 1) p-firstBlockReference b 1).le_opNorm slowAxis).trans
      ((mul_le_mul (d.endpoint p hp).2.2.1 n (norm_nonneg _) (by norm_num)).trans_eq (mul_one _))
  have tri := norm_add_le (h-firstBlockReference b 1 slowAxis) (firstBlockReference b 1 slowAxis)
  rw [sub_add_cancel] at tri
  have nh : ‖h‖ ≤ 111/10 := by linarith only [tri,eh,slow_reference_size d]
  have inv : Real.exp (-b.gp) ≤ 1/44000 := by
    rw [Real.exp_neg,one_div]
    exact (inv_le_inv₀ (Real.exp_pos _) (by norm_num)).mpr (fast_gain_lower d.graph.1)
  have nv : ‖v‖ ≤ (1/44000)*(111/10) := by
    simp only [v,norm_smul,Real.norm_eq_abs,abs_of_pos (Real.exp_pos _)]
    exact mul_le_mul inv nh (norm_nonneg _) (by norm_num)
  have ⟨df,err⟩ := section_state_tangent d cert hp slowAxis
  let k := P (fderiv ℝ (sectionState d) p slowAxis)
  change |k/G^4-P v| ≤ (77/1000)*‖tangentWeight v‖ at err
  have axis : HasDerivAt (fun s : ℝ => (![t,s] : CutoffPoint)) slowAxis z := by
    apply hasDerivAt_pi.mpr; intro i; fin_cases i
    · exact hasDerivAt_const z t
    · exact hasDerivAt_id z
  have ds := P.hasFDerivAt.comp_hasDerivAt z (df.hasFDerivAt.comp_hasDerivAt z axis)
  change HasDerivAt (fun s => sectionFast d s t) k z at ds
  have proj : |P v| ≤ 35*‖v‖ := fast_physical_bound d.graph.1 _
  have sum := abs_add_le (k/G^4-P v) (P v)
  rw [sub_add_cancel] at sum
  have bd : |k/G^4| ≤ 11/1000 := by linarith only [sum,proj,err,nv,(tangent_weight_bounds v).2]
  have pos : 0 < G^4 := by dsimp [G]; positivity
  rw [abs_div,abs_of_pos pos] at bd
  exact ⟨ds.differentiableAt,ds.deriv.symm ▸ (div_le_iff₀ pos).mp bd⟩

theorem slow_section_chord (d : FirstJoinData) (cert : UpstreamControl d)
    {t z z' : ℝ} (ht : t ∈ fastFiber 0) (hz : z ∈ fastFiber 1) (hz' : z' ∈ fastFiber 1) :
    |sectionFast d z t-sectionFast d z' t| ≤ (11/1000)*(Real.exp d.modes.gp)^4*|z-z'| := by
  let f s := sectionFast d s t
  have chord {x y : ℝ} (hx : x ∈ fastFiber 1) (hy : y ∈ fastFiber 1) (hxy : x ≤ y) :
      |f y-f x| ≤ (11/1000)*(Real.exp d.modes.gp)^4*(y-x) := by
    have sub : Icc x y ⊆ fastFiber 1 := Icc_subset_Icc hx.1 hy.2
    have b := norm_image_sub_le_of_norm_deriv_le_segment' (f := f) (a := x) (b := y)
      (fun s hs => (slow_section_derivative d cert ht (sub hs)).1.hasDerivAt.hasDerivWithinAt)
      (fun s hs => (slow_section_derivative d cert ht (sub (Ico_subset_Icc_self hs))).2)
      y ⟨hxy,le_rfl⟩
    exact b
  rcases le_total z' z with h|h
  · rw [abs_of_nonneg (sub_nonneg.mpr h)]
    exact chord hz' hz h
  · rw [abs_sub_comm (sectionFast d z t),abs_sub_comm z,abs_of_nonneg (sub_nonneg.mpr h)]
    exact chord hz hz' h

end HopfSpec
