import HopfSpec.PhaseTubePassage
import HopfSpec.UnitVariation

noncomputable section
open Set Metric Filter Asymptotics
open scoped Topology ContDiff NNReal
namespace HopfSpec.PhaseTube

def leftEnd : ℝ := -(501/500)
def start : ℝ := leftEnd-1/400
abbrev domain := Icc start (0:ℝ)
abbrev bracket := Icc leftEnd (-1:ℝ)
abbrev stateBall := closedBall freshPoint (1/2:ℝ)

def Segment (c : CutoffPoint) (w : ℝ → ProfilePoint) : Prop :=
  w 0=coldSlice reverseColdFlux c ∧
  solvesOn (fun _ => profileField leftParam) w start 0 ∧
  (∀ t ∈ Icc (-1:ℝ) 0, marker<w t 0) ∧
  (w leftEnd 0<marker ∧ ∀ t∈Icc start leftEnd, w t∈closedBall (w leftEnd) (1/20:ℝ)) ∧
  (∀ t ∈ bracket, phaseBox (w t)) ∧ ∀ t ∈ domain, w t ∈ stateBall

theorem departure_box {x y : ProfilePoint} (hx : phaseBox x) (hy : y∈closedBall x (1/20)) :
    y 0∈Icc (57/100) (69/100) ∧ y 1∈Icc (23/100) (37/100) ∧
    y 2∈Icc (85/100) (103/100) ∧ y 3∈Icc (-(1/100)) (14/100) := by
  obtain ⟨v,e,z,j⟩ := hx
  have b (i : Fin 4) : -(1/20:ℝ)≤y i-x i ∧ y i-x i≤1/20 :=
    abs_le.mp ((dist_le_pi_dist y x i).trans (show dist y x≤1/20 from hy))
  exact ⟨⟨by linarith only [v.1,(b 0).1],by linarith only [v.2,(b 0).2]⟩,
    ⟨by linarith only [e.1,(b 1).1],by linarith only [e.2,(b 1).2]⟩,
    ⟨by linarith only [z.1,(b 2).1],by linarith only [z.2,(b 2).2]⟩,
    ⟨by linarith only [j.1,(b 3).1],by linarith only [j.2,(b 3).2]⟩⟩

private theorem departure_bounds {x y : ProfilePoint} (hx : phaseBox x)
    (hy : y ∈ closedBall x (1/20)) :
    y ∈ stateBall ∧ 0 < y 0 ∧ ‖profileField leftParam y‖≤20 := by
  obtain ⟨V,E,Z,J⟩ := departure_box hx hy
  have vp : 0<y 0 := by linarith only [V.1]
  refine ⟨?_,vp,?_⟩
  · apply (dist_pi_le_iff (by norm_num : (0:ℝ)≤1/2)).2
    intro i; fin_cases i <;> simp [freshPoint,freshEnergy,Real.dist_eq,Matrix.cons_val_two,Matrix.cons_val_three] <;>
      apply abs_le.mpr <;> constructor <;> linarith only [V.1,V.2,E.1,E.2,Z.1,Z.2,J.1,J.2]
  have square : (y 0-1)^2≤1/4 := by
    have h : |y 0-1|≤1/2 := abs_le.mpr ⟨by linarith only [V.1],by linarith only [V.2]⟩
    nlinarith only [sq_le_sq.mpr (show |y 0-1|≤|(1/2:ℝ)| by rwa [abs_of_nonneg (by norm_num : (0:ℝ)≤1/2)])]
  have prod : |y 0*(y 0-1)|≤1/2 := by
    rw [abs_mul,abs_of_pos vp]
    exact (mul_le_mul (V.2.trans (by norm_num : (69/100:ℝ)≤1))
      (abs_le.mpr ⟨by linarith only [V.1],by linarith only [V.2]⟩ : |y 0-1|≤1/2)
      (abs_nonneg _) zero_le_one).trans_eq (one_mul _)
  have mom : |gasMomentum (y 0) (y 1)|≤1 := by
    unfold gasMomentum gammaG freshEnergy; rw [abs_neg]; apply abs_le.mpr
    constructor <;> linarith only [(abs_le.mp prod).1,(abs_le.mp prod).2,V.1,V.2,E.1,E.2]
  have energy : |gasEnergy (y 0) (y 1) (y 2) (y 3)|≤1 := by
    unfold gasEnergy gammaG freshEnergy heat; apply abs_le.mpr
    constructor <;> linarith only [square,sq_nonneg (y 0-1),V.1,V.2,E.1,E.2,Z.1,Z.2,J.1,J.2]
  have gap : 0<y 1-ignitionTemp := by unfold ignitionTemp; linarith only [E.1]
  have iq : |ignition leftParam (y 1)|≤1/32 := by
    rw [ignition,if_pos (sub_pos.mp gap),abs_of_pos (Real.exp_pos _)]
    have ex : -leftParam/(y 1-ignitionTemp)≤ -5 := by
      apply (div_le_iff₀ gap).2; unfold ignitionTemp leftParam; linarith only [E.2]
    apply (Real.exp_le_exp.mpr ex).trans
    rw [Real.exp_neg,←one_div]; apply one_div_le_one_div_of_le (by norm_num)
    have h := pow_le_pow_left₀ (by norm_num : (0:ℝ)≤2)
      (show (2:ℝ)≤Real.exp 1 by linarith only [Real.add_one_le_exp (1:ℝ)]) 5
    norm_num at h; exact h
  have rateB : |rate leftParam|≤120 := by
    rw [abs_of_nonneg (by linarith only [(calibrated_rate_bounds (a := leftParam)
      ⟨le_rfl,by norm_num [leftParam,rightParam]⟩).1])]; exact base_rate_upper
  have q : |rate leftParam*ignition leftParam (y 1)*y 2|≤8 := by
    rw [abs_mul,abs_mul,abs_of_nonneg (by linarith only [Z.1] : 0≤y 2)]
    have h := mul_le_mul (mul_le_mul rateB iq (abs_nonneg _) (by norm_num)) Z.2
      (by linarith only [Z.1]) (by norm_num)
    linarith only [h]
  have flux : |(y 0)^2*y 3/diffusivity|≤3 := by
    rw [abs_div,abs_mul,abs_of_nonneg (sq_nonneg _)]
    have h := mul_le_mul (pow_le_pow_left₀ vp.le V.2 2)
      (abs_le.mpr ⟨by linarith only [J.1],J.2⟩ : |y 3|≤14/100) (abs_nonneg _) (by norm_num)
    rw [abs_of_pos (by norm_num [diffusivity] : 0<diffusivity)]; unfold diffusivity; linarith only [h]
  rw [profileField_eq_components _ vp.ne']
  apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ)≤20)).2
  intro i; fin_cases i
  · change |gasMomentum _ _ /diffusivity|≤20
    rw [abs_div,abs_of_pos (by norm_num [diffusivity] : 0<diffusivity)]; unfold diffusivity; linarith only [mom]
  · change |y 0*gasEnergy _ _ _ _ /diffusivity|≤20
    rw [abs_div,abs_mul,abs_of_pos vp]
    have h := mul_le_mul V.2 energy (abs_nonneg _) (by norm_num)
    rw [abs_of_pos (by norm_num [diffusivity] : 0<diffusivity)]; unfold diffusivity; linarith only [h]
  · exact flux.trans (by norm_num)
  · exact (abs_sub ..).trans (by linarith only [q,flux])

theorem continued_segment {c : CutoffPoint} (hc : c∈selectedBox) : ∃ w, Segment c w := by
  obtain ⟨w,anchor,ow,above,below,box,mem⟩ := bounded_physical_segment hc
  let x := w leftEnd
  have hx : phaseBox x := box _ (left_mem_Icc.mpr (by norm_num [leftEnd]))
  let B := closedBall x (1/20:ℝ)
  have sm y (hy : y∈B) := ig_profile_smooth (a := leftParam) (by norm_num [leftParam])
    (departure_bounds hx hy).2.1
  have cf : ContinuousOn (fderiv ℝ (profileField leftParam)) B := fun y hy =>
    ((sm y hy).fderiv_right (m := 0) (by norm_num)).continuousAt.continuousWithinAt
  obtain ⟨k,hk⟩ := (isCompact_closedBall x (1/20)).exists_bound_of_continuousOn cf
  have lp := tubeLipschitz_of_jacobian (fun y (hy : y∈B) =>
    ((sm y hy).differentiableAt (by norm_num)).hasFDerivAt.hasFDerivWithinAt) hk
  let pb : PicardLindelof ProfilePoint := {
    toFun := fun _ => profileField leftParam, tMin := start, tMax := leftEnd,
    t₀ := ⟨leftEnd,by norm_num [start],le_rfl⟩, x₀ := x, C := 20, R := 1/20, L := Real.toNNReal k,
    isPicardLindelof := {
      ht₀ := ⟨by norm_num [start],le_rfl⟩, hR := by norm_num,
      lipschitz := fun _ _ => lp, cont := fun _ _ => continuousOn_const,
      norm_le := fun _ _ _ hy => (departure_bounds hx hy).2.2,
      C_mul_le_R := by norm_num [start,leftEnd] } }
  obtain ⟨v,v₁,ov,stay⟩ := picard_in_ball pb
  obtain ⟨V,sol,first,last⟩ := joinExactSegments (a := start) (b := leftEnd) (c := 0)
    (by norm_num [start]) (by norm_num [leftEnd]) ov ow (Eq.symm v₁)
  have late : EqOn V w (Icc leftEnd 0) := last
  refine ⟨V,(late ⟨by norm_num [leftEnd],le_rfl⟩).trans anchor,sol,?_,?_,?_,?_⟩
  · intro t ht; rw [late ⟨(by norm_num [leftEnd] : leftEnd≤ -1).trans ht.1,ht.2⟩]; exact above _ ht
  · rw [late ⟨le_rfl,by norm_num [leftEnd]⟩]
    exact ⟨below,fun t ht => first ht ▸ stay t ht⟩
  · intro t ht; rw [late ⟨ht.1,ht.2.trans (by norm_num)⟩]; exact box _ ht
  · intro t ht; rcases le_total t leftEnd with a|a
    · rw [first ⟨ht.1,a⟩]; exact (departure_bounds hx (stay t ⟨ht.1,a⟩)).1
    · rw [late ⟨a,ht.2⟩]; exact mem t ⟨a,ht.2⟩

def orbit (c : CutoffPoint) : ℝ → ProfilePoint := by
  classical
  exact if hc : c∈selectedBox then Classical.choose (continued_segment hc) else fun _ => coldSlice reverseColdFlux c

theorem orbit_spec {c : CutoffPoint} (hc : c∈selectedBox) : Segment c (orbit c) := by
  unfold orbit; rw [dif_pos hc]; exact Classical.choose_spec (continued_segment hc)

def inlet : CutoffPoint →L[ℝ] ProfilePoint :=
  ContinuousLinearMap.pi ![ContinuousLinearMap.proj 0,ContinuousLinearMap.proj 1,0,0]

theorem inlet_sub (x y : CutoffPoint) :
    coldSlice reverseColdFlux y-coldSlice reverseColdFlux x=inlet (y-x) := by
  funext i; fin_cases i <;> simp [coldSlice,freshChart,inlet,Matrix.cons_val_two,Matrix.cons_val_three]

theorem inlet_bound (h : CutoffPoint) : ‖inlet h‖≤‖h‖ := by
  apply (pi_norm_le_iff_of_nonneg (norm_nonneg h)).2
  intro i; fin_cases i
  · exact norm_le_pi_norm h 0
  · exact norm_le_pi_norm h 1
  · simp [inlet,Matrix.cons_val_two]
  · simp [inlet,Matrix.cons_val_three]

def run (c : CutoffPoint) (t : ℝ) := orbit c (start*t)
def scaledField (x : ProfilePoint) : ProfilePoint := start • profileField leftParam x

theorem run_spec {c : CutoffPoint} (hc : c∈selectedBox) :
    run c 0=coldSlice reverseColdFlux c ∧ solvesOn (fun _ => scaledField) (run c) 0 1 ∧
    ∀ t ∈ unitSegment, run c t ∈ stateBall := by
  have h := orbit_spec hc
  have maps : MapsTo (fun t : ℝ => start*t) unitSegment domain := by
    intro t ht; change start≤start*t ∧ start*t≤0
    unfold start leftEnd; constructor <;> linarith only [ht.1,ht.2]
  refine ⟨by simpa [run] using h.1,?_,fun t ht => h.2.2.2.2.2 _ (maps ht)⟩
  intro t ht
  have d : HasDerivAt (fun s : ℝ => start*s) start t := by simpa using (hasDerivAt_id t).const_mul start
  exact (h.2.1 _ (maps ht)).scomp t d.hasDerivWithinAt maps

private theorem smooth_on_ball {x : ProfilePoint} (hx : x ∈ stateBall) :
    ContDiffAt ℝ ∞ (profileField leftParam) x := by
  have b := (dist_le_pi_dist x freshPoint 0).trans (show dist x freshPoint≤1/2 from hx)
  change |x 0-1|≤1/2 at b
  apply ig_profile_smooth (by norm_num [leftParam])
  linarith only [(abs_le.mp b).1]

theorem uniform_constants : ∃ K H : ℝ≥0, 1≤(K:ℝ) ∧
    (∀ x ∈ stateBall, ‖fderiv ℝ scaledField x‖≤K) ∧
    LipschitzOnWith K scaledField stateBall ∧ LipschitzOnWith H (fderiv ℝ scaledField) stateBall := by
  have sm x (hx : x∈stateBall) : ContDiffAt ℝ ∞ scaledField x :=
    contDiffAt_const.smul (smooth_on_ball hx)
  have s₁ x (hx : x∈stateBall) := (sm x hx).fderiv_right (m := 2) (by decide)
  have s₂ x (hx : x∈stateBall) := (s₁ x hx).fderiv_right (m := 1) (by norm_num)
  obtain ⟨k,hk⟩ := (isCompact_closedBall freshPoint (1/2:ℝ)).exists_bound_of_continuousOn
    (f := fderiv ℝ scaledField) (fun x hx => (s₁ x hx).continuousAt.continuousWithinAt)
  obtain ⟨j,hj⟩ := (isCompact_closedBall freshPoint (1/2:ℝ)).exists_bound_of_continuousOn
    (f := fderiv ℝ (fderiv ℝ scaledField)) (fun x hx => (s₂ x hx).continuousAt.continuousWithinAt)
  let K := max 1 (Real.toNNReal k)
  have b x (hx : x∈stateBall) : ‖fderiv ℝ scaledField x‖≤(K:ℝ) :=
    ((hk x hx).trans (Real.le_coe_toNNReal _)).trans (NNReal.coe_le_coe.mpr (le_max_right ..))
  exact ⟨K,Real.toNNReal j,by simp [K],b,
    (convex_closedBall ..).lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
      (fun x hx => ((sm x hx).differentiableAt (by norm_num)).hasFDerivAt.hasFDerivWithinAt)
      (fun x hx => NNReal.coe_le_coe.mp (b x hx)),
    (convex_closedBall ..).lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
      (fun x hx => ((s₁ x hx).differentiableAt (by norm_num)).hasFDerivAt.hasFDerivWithinAt)
      (fun x hx => NNReal.coe_le_coe.mp ((hj x hx).trans (Real.le_coe_toNNReal _)))⟩

theorem compare_labels {K : ℝ≥0} (lip : LipschitzOnWith K scaledField stateBall)
    {x y : CutoffPoint} (hx : x∈selectedBox) (hy : y∈selectedBox) {t : ℝ} (ht : t∈unitSegment) :
    ‖run y t-run x t‖≤Real.exp K*‖y-x‖ := by
  obtain ⟨ix,ox,mx⟩ := run_spec hx
  obtain ⟨iy,oy,my⟩ := run_spec hy
  have e := dist_le_of_trajectories_ODE_of_mem (v := fun _ => scaledField) (s := fun _ => stateBall)
    (fun _ _ => lip) (fun t ht => (oy t ht).continuousWithinAt)
    (fun t ht => (oy t (Ico_subset_Icc_self ht)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem ht))
    (fun t ht => my t (Ico_subset_Icc_self ht)) (fun t ht => (ox t ht).continuousWithinAt)
    (fun t ht => (ox t (Ico_subset_Icc_self ht)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem ht))
    (fun t ht => mx t (Ico_subset_Icc_self ht)) (le_refl _) t ht
  simp only [dist_eq_norm,ix,iy,inlet_sub,sub_zero] at e
  simpa [mul_comm] using e.trans (mul_le_mul (inlet_bound _) (Real.exp_le_exp.mpr
    (mul_le_of_le_one_right K.coe_nonneg ht.2)) (Real.exp_pos _).le (norm_nonneg _))

/-- A uniform quadratic remainder implies the relative Frechet derivative, including
points on the boundary of the certified label box. -/
theorem derivative_of_quadratic {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {f : CutoffPoint → E} {S : Set CutoffPoint} {x : CutoffPoint} {J : CutoffPoint →L[ℝ] E} {C : ℝ}
    (bound : ∀ y ∈ S, ‖f y-f x-J (y-x)‖≤C*‖y-x‖^2) : HasFDerivWithinAt f J S x := by
  apply (hasFDerivAtFilter_iff_isLittleO).2
  apply isLittleO_iff.mpr
  intro ε he
  have small : ∀ᶠ y in 𝓝 x, C*‖y-x‖<ε := by
    have ct : Continuous (fun y : CutoffPoint => C*‖y-x‖) := by fun_prop
    exact ct.continuousAt (Iio_mem_nhds (by simpa using he : C*‖x-x‖<ε))
  filter_upwards [small.filter_mono nhdsWithin_le_nhds,self_mem_nhdsWithin] with y hy hS
  exact (bound y hS).trans ((show C*‖y-x‖^2=C*‖y-x‖*‖y-x‖ by ring) ▸
    mul_le_mul_of_nonneg_right hy.le (norm_nonneg _))

abbrev Columns := CutoffPoint →L[ℝ] ProfilePoint

/-- The same pair of variation columns differentiates the actual solution at every
fixed clock. The quadratic remainder is uniform in both labels and the clock. -/
theorem orbit_variations {K H : ℝ≥0} (hk : 1≤(K:ℝ))
    (bd : ∀ z∈stateBall, ‖fderiv ℝ scaledField z‖≤K)
    (lip : LipschitzOnWith K scaledField stateBall) (jac : LipschitzOnWith H (fderiv ℝ scaledField) stateBall)
    {x : CutoffPoint} (hx : x∈selectedBox) :
    ∃ M : ℝ → Columns, M 0=inlet ∧
      (∀ h, solvesOn (fun t z => fderiv ℝ scaledField (run x t) z) (fun t => M t h) 0 1) ∧
      ∀ t ∈ unitSegment, (∀ h, ‖M t h‖≤Real.exp (K*t)*‖h‖) ∧
        HasFDerivWithinAt (fun y => run y t) (M t) selectedBox x ∧
        ∀ y∈selectedBox, ‖run y t-run x t-M t (y-x)‖≤
          (Real.exp K*((H:ℝ)*(Real.exp K)^2))*‖y-x‖^2 := by
  obtain ⟨i₀,ox,mx⟩ := run_spec hx
  let A t := fderiv ℝ scaledField (run x t)
  have ct : ContinuousOn A unitSegment :=
    jac.continuousOn.comp (fun t ht => (ox t ht).continuousWithinAt) mx
  obtain ⟨V,v0,vb,dv⟩ := unit_linear_flow_bound K A ct (fun t ht => bd _ (mx t ht))
  let M t : Columns := (V t).comp inlet
  refine ⟨M,by simp [M,v0],fun h => dv (inlet h),?_⟩
  intro t ht
  have rem (y : CutoffPoint) (hy : y∈selectedBox) :
      ‖run y t-run x t-M t (y-x)‖≤(Real.exp K*(H*(Real.exp K)^2))*‖y-x‖^2 := by
    obtain ⟨iy,oy,my⟩ := run_spec hy
    let d := y-x
    let z s := run y s-run x s-M s d
    let dz s := scaledField (run y s)-scaledField (run x s)-A s (M s d)
    have hd s (hs : s∈unitSegment) : HasDerivWithinAt z (dz s) unitSegment s :=
      ((oy s hs).sub (ox s hs)).sub (dv (inlet d) s hs)
    have eb s (hs : s∈unitSegment) : ‖dz s‖≤K*‖z s‖+H*(Real.exp K*‖d‖)^2 := by
      have sm w (hw : w ∈ stateBall) : DifferentiableAt ℝ scaledField w :=
        (show ContDiffAt ℝ ∞ scaledField w from contDiffAt_const.smul (smooth_on_ball hw)).differentiableAt (by norm_num)
      have q := quadratic_remainder_on (convex_closedBall ..) sm jac (mx s hs) (my s hs)
      have b := q.trans (mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ (norm_nonneg _) (compare_labels lip hx hy hs) 2) H.coe_nonneg)
      have eqn : dz s=A s (z s)+(scaledField (run y s)-scaledField (run x s)-A s (run y s-run x s)) := by
        simp only [dz,z,map_sub]; abel
      rw [eqn]
      exact (norm_add_le ..).trans (add_le_add (((A s).le_opNorm _).trans
        (mul_le_mul_of_nonneg_right (bd _ (mx s hs)) (norm_nonneg _))) b)
    have e := unit_defect hk (by positivity) hd eb ht
    have z0 : z 0=0 := by simp [z,M,v0,i₀,iy,inlet_sub,d]
    rw [z0,norm_zero,zero_add] at e
    exact e.trans_eq (by ring)
  exact ⟨fun h => ((V t).le_opNorm _).trans (mul_le_mul (vb t ht) (inlet_bound h)
    (norm_nonneg _) (Real.exp_pos _).le),derivative_of_quadratic rem,rem⟩

end HopfSpec.PhaseTube
