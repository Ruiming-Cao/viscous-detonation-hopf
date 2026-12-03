import HopfSpec.TailBlock

noncomputable section
open Set Metric MeasureTheory
open scoped Topology NNReal Interval
namespace HopfSpec

def baseField (x : ProfilePoint) := profileField leftParam (burntPoint+x)
def baseMatrix := fderiv ℝ (profileField leftParam) burntPoint
def flowRadius : ℝ := 1/10^10

private theorem base_param : leftParam ∈ Icc leftParam rightParam :=
  ⟨le_rfl,by norm_num [leftParam,rightParam]⟩

theorem base_rate_upper : rate leftParam ≤ 120 := by
  let T := zndTemperature
  have gap z (hz : z ∈ Icc (1/2:ℝ) 1) : 3/8 ≤ T z-ignitionTemp := by
    have hz' : z ∈ Icc (0:ℝ) 1 := ⟨by linarith only [hz.1],hz.2⟩
    obtain ⟨w,_,roots⟩ := strongBranch_root hz'
    have e := (roots _).2 (Or.inl rfl)
    change (gammaG+2)*(zndVolume z)^2-2*((gammaG+1)*(gammaG*freshEnergy+1))*zndVolume z+
      gammaG*(1+2*(gammaG+1)*freshEnergy+2*heat*(1-z))=0 at e
    norm_num [gammaG,freshEnergy,heat] at e
    have v : 1/10 ≤ zndVolume z := by nlinarith only [e,sq_nonneg (zndVolume z-1/10),hz.2]
    have vu := (strongBranch_volume_bounds hz').2
    dsimp [T,zndTemperature,ignitionTemp,gammaG,freshEnergy]
    nlinarith only [v,mul_nonneg (sub_nonneg.mpr v)
      (show 0 ≤ 1-zndVolume z-1/10 by linarith only [vu])]
  let f z := Real.exp (leftParam/(T z-ignitionTemp))/z
  have hI : (1/2:ℝ) ≤ 1 := by norm_num
  have fi : ContinuousOn f (Icc (1/2:ℝ) 1) :=
    (Real.continuous_exp.comp_continuousOn (continuousOn_const.div
      (continuous_zndTemperature.continuousOn.sub continuousOn_const)
      (fun z hz => (show 0 < T z-ignitionTemp by linarith only [gap z hz]).ne'))).div
      continuousOn_id (fun z hz => (show 0 < z by linarith only [hz.1]).ne')
  have ex : Real.exp 7 ≤ 1200 := (expCheck_sound (I := NonemptyInterval.pure 7)
    (J := ⟨(0,1200),by decide⟩) (m := 8) (n := 8) (by decide +kernel)
    (x := (7:ℝ)) ⟨by norm_num,by norm_num⟩).2
  have up z (hz : z ∈ Icc (1/2:ℝ) 1) : f z ≤ 2400 := by
    have hd : 0 < T z-ignitionTemp := by linarith only [gap z hz]
    have h := (Real.exp_le_exp.mpr ((div_le_iff₀ hd).mpr
      (show leftParam ≤ 7*(T z-ignitionTemp) by unfold leftParam; linarith only [gap z hz]))).trans ex
    exact (div_le_iff₀ (show 0 < z by linarith only [hz.1])).mpr (by linarith only [h,hz.1])
  have e : rate leftParam = (∫ z in (1/2:ℝ)..1, f z)/10 := by
    unfold rate
    congr 1
    apply intervalIntegral.integral_congr
    intro z hz
    rw [uIcc_of_le hI] at hz
    have hd : ignitionTemp < T z := by linarith only [gap z hz]
    simp [f,T,ignition,if_pos hd,neg_div,Real.exp_neg,div_eq_mul_inv,mul_comm]
  have h := intervalIntegral.integral_mono_on (μ := volume) hI (fi.intervalIntegrable_of_Icc hI)
    (intervalIntegrable_const (c := (2400:ℝ))) up
  rw [intervalIntegral.integral_const] at h
  simp only [smul_eq_mul] at h
  rw [e]; linarith

theorem baseMatrix_bound : ‖baseMatrix‖ ≤ 16 := by
  let V := zndVolume 0
  have v : 25601/100000 ≤ V ∧ V ≤ 25603/100000 := burntVolume_certified
  let A := burntJacobian leftParam
  have ac : |V*(V-1-gammaG*freshEnergy)/diffusivity| ≤ 4 := by
    rw [abs_le]; norm_num [gammaG,freshEnergy,diffusivity]
    constructor <;> nlinarith only [v.1,v.2,sq_nonneg (V-1/4),
      mul_nonneg (show 0 ≤ 26/100-V by linarith only [v.2]) (show 0 ≤ 26/100+V by linarith only [v.1])]
  have am : |V^2/diffusivity| ≤ 2 := by
    rw [abs_le]; norm_num [diffusivity]
    constructor <;> nlinarith only [sq_nonneg V,mul_nonneg
      (show 0 ≤ 26/100-V by linarith only [v.2]) (show 0 ≤ 26/100+V by linarith only [v.1])]
  have kr := (calibrated_rate_bounds base_param).1
  have ki := burntIgnition_certified base_param
  have ak : |rate leftParam*ignition leftParam (zndTemperature 0)| ≤ 8 := by
    rw [abs_of_nonneg (mul_nonneg (by linarith only [kr]) (by linarith only [ki.1]))]
    exact (mul_le_mul base_rate_upper ki.2 (by linarith only [ki.1]) (by norm_num)).trans_eq (by norm_num)
  have row (i : Fin 4) : ∑ j, |A i j| ≤ 16 := by
    rw [Fin.sum_univ_four]
    fin_cases i
    · change |(1-2*V+gammaG*freshEnergy)/diffusivity| + |-gammaG/diffusivity|+|0|+|0| ≤ 16
      norm_num [gammaG,freshEnergy,diffusivity,abs_le]
      rw [abs_of_nonneg (by linarith only [v.2])]
      linarith only [v.1]
    · change |V*(V-1-gammaG*freshEnergy)/diffusivity|+|-V/diffusivity|+|-V*heat/diffusivity|+|-V*heat/diffusivity| ≤ 16
      have h₁ : |-V/diffusivity| ≤ 52/10 := by rw [abs_le]; norm_num [diffusivity]; constructor <;> linarith only [v.1,v.2]
      have h₂ : |-V*heat/diffusivity| ≤ 33/10 := by rw [abs_le]; norm_num [heat,diffusivity]; constructor <;> linarith only [v.1,v.2]
      linarith only [ac,h₁,h₂]
    · change |(0:ℝ)|+|0|+|0|+|V^2/diffusivity| ≤ 16
      simpa only [abs_zero,zero_add] using am.trans (by norm_num : (2:ℝ) ≤ 16)
    · change |(0:ℝ)|+|0|+|rate leftParam*ignition leftParam (zndTemperature 0)|+|-(V^2)/diffusivity| ≤ 16
      rw [neg_div,abs_neg,abs_zero,zero_add,zero_add]; linarith only [ak,am]
  apply ContinuousLinearMap.opNorm_le_bound _ (by norm_num)
  intro x
  apply (pi_norm_le_iff_of_nonneg (by positivity : 0 ≤ 16*‖x‖)).mpr
  intro i
  change |(fderiv ℝ (profileField leftParam) burntPoint x) i| ≤ _
  rw [burntJacobian_derivative]
  change |∑ j, A i j*x j| ≤ _
  calc _ ≤ ∑ j, |A i j*x j| := Finset.abs_sum_le_sum_abs _ _
       _ ≤ ∑ j, |A i j| * ‖x‖ := Finset.sum_le_sum fun j _ => by
         rw [abs_mul]; exact mul_le_mul_of_nonneg_left (norm_le_pi_norm x j) (abs_nonneg _)
       _ ≤ _ := by rw [←Finset.sum_mul]; exact mul_le_mul_of_nonneg_right (row i) (norm_nonneg _)

theorem base_remainder_lip {r : ℝ} (hr : 0 ≤ r) (hs : r ≤ 1/100) :
    LipschitzOnWith (Real.toNNReal (3100*r)) (fun x => baseField x-baseMatrix x) (closedBall 0 r) := by
  have l := burnt_remainder_lipschitz base_param hr hs
  apply LipschitzOnWith.of_dist_le_mul
  intro x hx y hy
  change dist (profileField leftParam (burntPoint+x)-fderiv ℝ _ burntPoint x)
    (profileField leftParam (burntPoint+y)-fderiv ℝ _ burntPoint y) ≤ _
  rw [burntJacobian_derivative,burntJacobian_derivative,Real.coe_toNNReal _ (by positivity)]
  have h := l.dist_le_mul x hx y hy
  have kr := (calibrated_rate_bounds base_param).1
  rw [Real.coe_toNNReal _ (by positivity),abs_of_nonneg (by linarith only [kr])] at h
  exact h.trans (mul_le_mul_of_nonneg_right
    (by nlinarith only [mul_le_mul_of_nonneg_right base_rate_upper hr,hr]) dist_nonneg)

theorem baseField_zero : baseField 0=0 := by simpa [baseField] using (profile_end_equilibria leftParam).2

theorem baseField_lip_on {r : ℝ} (hr : 0 ≤ r) (hs : r ≤ 1/10000) :
    LipschitzOnWith 17 baseField (closedBall 0 r) := by
  have h := base_remainder_lip hr (hs.trans (by norm_num))
  have l := h.add baseMatrix.lipschitz.lipschitzOnWith
  apply LipschitzOnWith.of_dist_le_mul
  intro x hx y hy
  have d := l.dist_le_mul x hx y hy
  simp only [sub_add_cancel,Pi.add_apply] at d
  apply d.trans
  apply mul_le_mul_of_nonneg_right _ dist_nonneg
  rw [NNReal.coe_add,Real.coe_toNNReal _ (by positivity)]
  change 3100*r+‖baseMatrix‖ ≤ 17
  linarith only [hs,baseMatrix_bound]

theorem baseField_lip : LipschitzOnWith 17 baseField (closedBall 0 flowRadius) :=
  baseField_lip_on (by norm_num [flowRadius]) (by norm_num [flowRadius])

theorem baseField_smooth_near {x : ProfilePoint} (hx : ‖x‖ ≤ 1/10000) : ContDiffAt ℝ 3 baseField x := by
  have lo i := abs_le.mp ((norm_le_pi_norm x i).trans hx)
  have hv : 0 < (burntPoint+x) 0 := by change 0 < zndVolume 0+x 0; linarith only [burntVolume_certified.1,(lo 0).1]
  have ht : ignitionTemp < (burntPoint+x) 1 := by change ignitionTemp < zndTemperature 0+x 1; unfold ignitionTemp; linarith only [burntTemperature_certified.1,(lo 1).1]
  exact (field_hot_smooth leftParam hv ht).comp x (contDiffAt_const.add contDiffAt_id)

theorem baseField_smooth {x : ProfilePoint} (hx : ‖x‖ ≤ flowRadius) : ContDiffAt ℝ 3 baseField x :=
  baseField_smooth_near (hx.trans (by norm_num [flowRadius]))

theorem exp17_bound : Real.exp 17 ≤ 30000000 := (expCheck_sound (I := NonemptyInterval.pure 17)
  (J := ⟨(0,30000000),by decide⟩) (m := 20) (n := 10) (by decide +kernel)
  (x := (17:ℝ)) ⟨by norm_num,by norm_num⟩).2

theorem baseField_derivatives_on {r : ℝ} (hr : 0 < r) (hs : r ≤ 1/10000) :
    let B := closedBall (0 : ProfilePoint) (r/2)
    (∀ x ∈ B, DifferentiableAt ℝ baseField x ∧ ‖fderiv ℝ baseField x‖ ≤ 17) ∧
    ∃ H : ℝ≥0, LipschitzOnWith H (fderiv ℝ baseField) B := by
  let B := closedBall (0 : ProfilePoint) (r/2)
  have sm x (hx : x ∈ B) := baseField_smooth_near ((mem_closedBall_zero_iff.mp hx).trans
    (by linarith only [hr,hs] : r/2 ≤ 1/10000))
  constructor
  · intro x hx
    exact ⟨(sm x hx).differentiableAt (by norm_num),norm_fderiv_le_of_lipschitzOn ℝ
      (closedBall_mem_nhds_of_mem (mem_ball_zero_iff.mpr ((mem_closedBall_zero_iff.mp hx).trans_lt
        (by linarith only [hr] : r/2 < r)))) (baseField_lip_on hr.le hs)⟩
  · have d x (hx : x ∈ B) : ContDiffAt ℝ 2 (fderiv ℝ baseField) x := (sm x hx).fderiv_right (by norm_num)
    obtain ⟨M,hM⟩ := (isCompact_closedBall (0 : ProfilePoint) (r/2)).exists_bound_of_continuousOn
      (f := fderiv ℝ (fderiv ℝ baseField)) (fun x hx => ((d x hx).fderiv_right (m := 1)
        (by norm_num)).continuousAt.continuousWithinAt)
    refine ⟨M.toNNReal,(convex_closedBall (0 : ProfilePoint) _).lipschitzOnWith_of_nnnorm_fderiv_le
      (fun x hx => (d x hx).differentiableAt (by norm_num)) (fun x hx =>
        NNReal.coe_le_coe.mp ((hM x hx).trans (Real.le_coe_toNNReal M)))⟩

theorem baseField_derivatives :
    let B := closedBall (0 : ProfilePoint) (flowRadius/2)
    (∀ x ∈ B, DifferentiableAt ℝ baseField x ∧ ‖fderiv ℝ baseField x‖ ≤ 17) ∧
    ∃ H : ℝ≥0, LipschitzOnWith H (fderiv ℝ baseField) B :=
  baseField_derivatives_on (by norm_num [flowRadius]) (by norm_num [flowRadius])

theorem firstBlock_remainder {x : ProfilePoint} (hx : ‖x‖ ≤ 3/10^21) :
    ‖baseField x-baseMatrix x‖ ≤ (31/10^18)*‖x‖ ∧
    ‖fderiv ℝ baseField x-baseMatrix‖ ≤ 31/10^18 := by
  let r : ℝ := 1/10^20
  have hr : 0 ≤ r := by norm_num [r]
  have lx := base_remainder_lip hr (by norm_num [r])
  have inside : x ∈ ball 0 r := mem_ball_zero_iff.mpr (hx.trans_lt (by norm_num [r]))
  have n := lx.dist_le_mul x (ball_subset_closedBall inside) 0 (mem_closedBall_self hr)
  have v := norm_fderiv_le_of_lipschitzOn ℝ (closedBall_mem_nhds_of_mem inside) lx
  have df := (baseField_smooth (hx.trans (by norm_num [flowRadius]))).differentiableAt (by norm_num)
  rw [(df.hasFDerivAt.sub baseMatrix.hasFDerivAt).fderiv] at v
  rw [Real.coe_toNNReal _ (by positivity)] at n v
  simp only [baseField_zero,map_zero,sub_zero,dist_zero_right] at n
  norm_num [r] at n v ⊢
  exact ⟨n,v⟩

/-- A positive entry stays in the physical species quadrant on the unit
segment. Multiplication by exp(2t) controls the loss term in the flux. -/
theorem hot_block_species {w : ℝ → ProfilePoint}
    (ode : solvesOn (fun _ => profileField leftParam) w 0 1)
    (tube : ∀ t ∈ Icc (0:ℝ) 1, ‖w t-burntPoint‖ ≤ 1/100000)
    (iz : 0 < w 0 2) (ij : 0 < w 0 3) {t : ℝ} (ht : t ∈ Icc (0:ℝ) 1) :
    w 0 2 ≤ w t 2 ∧ w 0 3 ≤ Real.exp (2*t)*w t 3 := by
  let Z (s : ℝ) := w s 2
  let J (s : ℝ) := Real.exp (2*s)*w s 3
  have cw : ContinuousOn w (Icc (0:ℝ) 1) := fun s hs => (ode s hs).continuousWithinAt
  have cz : ContinuousOn Z (Icc (0:ℝ) 1) := (continuous_apply _).comp_continuousOn cw
  have cj : ContinuousOn J (Icc (0:ℝ) 1) :=
    (show Continuous (fun s : ℝ => Real.exp (2*s)) by fun_prop).continuousOn.mul
      ((continuous_apply _).comp_continuousOn cw)
  have mon {b : ℝ} (hb : b ∈ Icc (0:ℝ) 1)
      (pos : ∀ s ∈ Ioo 0 b, 0 < Z s ∧ 0 < J s) : Z 0 ≤ Z b ∧ J 0 ≤ J b := by
    have hm : Icc (0:ℝ) b ⊆ Icc 0 1 := Icc_subset_Icc_right hb.2
    have parts s (hs : s ∈ Ioo 0 b) :
        ∃ dz dj : ℝ, HasDerivAt Z dz s ∧ 0 ≤ dz ∧ HasDerivAt J dj s ∧ 0 ≤ dj := by
      have si : s ∈ Ioo (0:ℝ) 1 := ⟨hs.1,hs.2.trans_le hb.2⟩
      have d := hasDerivAt_pi.mp ((ode s (Ioo_subset_Icc_self si)).hasDerivAt (Icc_mem_nhds si.1 si.2))
      have near := (norm_le_pi_norm (w s-burntPoint) 0).trans (tube s (Ioo_subset_Icc_self si))
      change |w s 0-zndVolume 0| ≤ 1/100000 at near
      have vl : 0 < w s 0 := by linarith only [(abs_le.mp near).1,burntVolume_certified.1]
      have vu : w s 0 ≤ 26/100 := by linarith only [(abs_le.mp near).2,burntVolume_certified.2]
      have fv := profileField_eq_components leftParam vl.ne'
      let c := (w s 0)^2/diffusivity
      let k := rate leftParam*ignition leftParam (w s 1)
      have cc : 0 ≤ c := div_nonneg (sq_nonneg _) (by norm_num [diffusivity])
      have cu : c ≤ 2 := by dsimp [c,diffusivity]; nlinarith only [mul_nonneg (sub_nonneg.mpr vu) (add_nonneg vl.le (by norm_num : (0:ℝ) ≤ 26/100))]
      have kc : 0 ≤ k := by
        apply mul_nonneg (by linarith only [(calibrated_rate_bounds base_param).1])
        unfold ignition; split <;> positivity
      have wj : 0 < w s 3 := pos_of_mul_pos_right (pos s hs).2 (Real.exp_pos _).le
      have dz := d 2
      have dj := d 3
      dsimp only at dz dj
      rw [fv] at dz dj
      change HasDerivAt Z ((w s 0)^2*w s 3/diffusivity) s at dz
      change HasDerivAt (fun x => w x 3) (k*Z s-(w s 0)^2*w s 3/diffusivity) s at dj
      have eq : (w s 0)^2*w s 3/diffusivity=c*w s 3 := by unfold c; ring
      rw [eq] at dz dj
      have ex := (((hasDerivAt_id s).const_mul 2).exp).mul dj
      refine ⟨_,_,dz,mul_nonneg cc wj.le,ex,?_⟩
      dsimp only [id_eq]
      nlinarith only [mul_nonneg (Real.exp_pos (2*s)).le (mul_nonneg kc (pos s hs).1.le),
        mul_nonneg (Real.exp_pos (2*s)).le (mul_nonneg (sub_nonneg.mpr cu) wj.le)]
    have monot {f : ℝ → ℝ} (cf : ContinuousOn f (Icc 0 b))
        (df : ∀ s ∈ Ioo 0 b, ∃ d, HasDerivAt f d s ∧ 0 ≤ d) : f 0 ≤ f b := by
      apply monotoneOn_of_deriv_nonneg (convex_Icc _ _) cf _ _ (left_mem_Icc.mpr hb.1) (right_mem_Icc.mpr hb.1) hb.1
      · intro s hs; rw [interior_Icc] at hs
        obtain ⟨d,dd,_⟩ := df s hs; exact dd.differentiableAt.differentiableWithinAt
      · intro s hs; rw [interior_Icc] at hs
        obtain ⟨d,dd,hd⟩ := df s hs; rwa [dd.deriv]
    exact ⟨monot (cz.mono hm) (fun s hs => by obtain ⟨d,_,hd,hn,_⟩ := parts s hs; exact ⟨d,hd,hn⟩),
      monot (cj.mono hm) (fun s hs => by obtain ⟨_,d,_,_,hd,hn⟩ := parts s hs; exact ⟨d,hd,hn⟩)⟩
  let bad := {s : ℝ | s ∈ Icc (0:ℝ) 1 ∧ min (Z s) (J s) ≤ 0}
  have good : ∀ s ∈ Icc (0:ℝ) 1, 0 < Z s ∧ 0 < J s := by
    by_contra! hbad
    obtain ⟨s,hs,hf⟩ := hbad
    have badmem : s ∈ bad := ⟨hs,le_of_not_gt (fun h => not_lt_of_ge (hf (lt_min_iff.mp h).1) (lt_min_iff.mp h).2)⟩
    have cm : ContinuousOn (fun s => min (Z s) (J s)) (Icc 0 1) :=
      continuous_min.comp_continuousOn (cz.prodMk cj)
    have closed : IsClosed bad := isClosed_Icc.isClosed_le cm continuousOn_const
    have compact : IsCompact bad := isCompact_Icc.of_isClosed_subset closed (fun s hs => hs.1)
    obtain ⟨b,hb,hmin⟩ := compact.exists_isLeast ⟨s,badmem⟩
    have z0 : 0 < Z 0 := iz
    have j0 : 0 < J 0 := by simpa [J] using ij
    have both := mon hb.1 (fun y hy => lt_min_iff.mp (lt_of_not_ge (fun hybad =>
      (not_le_of_gt hy.2) (hmin ⟨⟨hy.1.le,hy.2.le.trans hb.1.2⟩,hybad⟩))))
    exact (not_lt_of_ge hb.2) (lt_min (z0.trans_le both.1) (j0.trans_le both.2))
  simpa [Z,J] using mon ht (fun s hs => good s ⟨hs.1.le,hs.2.le.trans ht.2⟩)

theorem firstBlock_species {w : ℝ → ProfilePoint}
    (ode : solvesOn (fun _ => profileField leftParam) w 0 1)
    (tube : ∀ t ∈ Icc (0:ℝ) 1, ‖w t-burntPoint‖ ≤ 3/10^21)
    (iz : 0 < w 0 2) (ij : 0 < w 0 3) {t : ℝ} (ht : t ∈ Icc (0:ℝ) 1) :
    w 0 2 ≤ w t 2 ∧ w 0 3 ≤ Real.exp (2*t)*w t 3 :=
  hot_block_species ode (fun s hs => (tube s hs).trans (by norm_num)) iz ij ht

end HopfSpec
