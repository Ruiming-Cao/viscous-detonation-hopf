import Round2sColdComparison

noncomputable section
open Set Metric
namespace HopfSpec.VolumeFlow
open TransitionNodes

def InPhysicalWindow (w : ProfilePoint) : Prop :=
  (11/20 ≤ w 0 ∧ w 0 ≤ 11/10) ∧ (0 ≤ w 1 ∧ w 1 ≤ 8/25) ∧
  (49/50 ≤ w 2+w 3 ∧ w 2+w 3 ≤ 51/50) ∧ (-1/100 ≤ w 3 ∧ w 3 ≤ 3/20)

theorem actual_physical_window (i : Fin 4) {x : ProfilePoint}
    (hx : ‖x-center (tailNode i)‖≤(radius (tailNode i):ℝ)) {t : ℝ} (ht : t∈Icc 0 (1/4)) :
    InPhysicalWindow (burntPoint+trajectory t x) := by
  have w:=last_four_window i hx ht
  refine ⟨⟨w.1 0,w.2 0⟩,⟨w.1 1,w.2 1⟩,?_,?_⟩
  · change _ ≤ 0+trajectory t x 2+(0+trajectory t x 3) ∧ 0+trajectory t x 2+(0+trajectory t x 3)≤51/50
    simp only [zero_add]
    exact ⟨w.1 2,w.2 2⟩
  · change _ ≤ 0+trajectory t x 3 ∧ 0+trajectory t x 3≤3/20
    simp only [zero_add]
    exact ⟨w.1 3,w.2 3⟩

private theorem prodB {a b A B : ℝ} (ha : |a|≤A) (hb : |b|≤B) : |a*b|≤A*B := by
  rw [abs_mul]; exact mul_le_mul ha hb (abs_nonneg _) ((abs_nonneg _).trans ha)

private theorem eng_size {w : ProfilePoint} (hw : InPhysicalWindow w) :
    |gasEnergy (w 0) (w 1) (w 2) (w 3)|≤38/100 := by
  obtain ⟨⟨vl,vr⟩,⟨el,er⟩,⟨nl,nr⟩,_⟩:=hw
  have a : |w 0-1|≤45/100 := abs_le.mpr ⟨by linarith,by linarith⟩
  have aa := (sq_le_sq₀ (abs_nonneg _) (by norm_num : (0:ℝ)≤45/100)).mpr a
  rw [sq_abs] at aa
  unfold gasEnergy freshEnergy gammaG heat
  exact abs_le.mpr ⟨by nlinarith only [sq_nonneg (w 0-1),nr,er,vr],by nlinarith only [aa,nl,el,vl]⟩

private theorem v_slope {v u : ℝ} (v1 : 11/20≤v) (v2 : v≤11/10)
    (u1 : 11/20≤u) (u2 : u≤11/10) :
    |u*((v+u)/2-1-gammaG*freshEnergy)| ≤ 31/100 := by
  unfold gammaG freshEnergy
  have hu : 0≤u := by linarith
  have low := mul_nonneg hu (sub_nonneg.mpr v1)
  have high := mul_nonneg hu (show 0≤11/5-(v+u) by linarith)
  exact abs_le.mpr ⟨by nlinarith only [low,sq_nonneg (u-29/40),u2],
    by nlinarith only [high,u2]⟩

theorem physical_lip64 {x y : ProfilePoint} (hx : InPhysicalWindow x) (hy : InPhysicalWindow y) :
    ‖profileField leftParam x-profileField leftParam y‖≤64*dist x y := by
  let d:=dist x y
  have D (k : Fin 4) : |x k-y k|≤d := dist_le_pi_dist x y k
  have d0 : 0≤d := dist_nonneg
  have E:=eng_size hx
  obtain ⟨⟨x0,X0⟩,⟨_,_⟩,⟨_,_⟩,⟨_,_⟩⟩:=hx
  obtain ⟨⟨y0,Y0⟩,⟨_,_⟩,⟨y2,Y2⟩,⟨y3,Y3⟩⟩:=hy
  have VY : |y 0|≤11/10 := abs_le.mpr ⟨by linarith only [y0],Y0⟩
  have VX : |x 0|≤11/10 := abs_le.mpr ⟨by linarith only [x0],X0⟩
  have JY : |y 3|≤3/20 := abs_le.mpr ⟨by linarith only [y3],Y3⟩
  have ZY : |y 2|≤103/100 := abs_le.mpr ⟨by linarith only [y2,Y3],by linarith only [Y2,y3]⟩
  have coef : |1+gammaG*freshEnergy-(x 0+y 0)|≤6/5 := by
    unfold gammaG freshEnergy
    exact abs_le.mpr ⟨by linarith only [X0,Y0],by linarith only [x0,y0]⟩
  have mom : |gasMomentum (x 0) (x 1)-gasMomentum (y 0) (y 1)|≤(7/5)*d := by
    rw [show gasMomentum (x 0) (x 1)-gasMomentum (y 0) (y 1) =
      (1+gammaG*freshEnergy-(x 0+y 0))*(x 0-y 0)-gammaG*(x 1-y 1) by unfold gasMomentum; ring]
    exact (abs_sub ..).trans ((add_le_add (prodB coef (D 0)) (prodB (by rw [abs_of_pos (by norm_num [gammaG] : 0<gammaG)]; rfl : |gammaG|≤1/5) (D 1))).trans_eq (by ring))
  let f (w : ProfilePoint):= w 0 * gasEnergy (w 0) (w 1) (w 2) (w 3)
  have en : |f x-f y|≤(16/5)*d := by
    let a:=gasEnergy (x 0) (x 1) (x 2) (x 3)+y 0*((x 0+y 0)/2-1-gammaG*freshEnergy)
    have ab : |a|≤69/100 := (abs_add_le ..).trans ((add_le_add E (v_slope x0 X0 y0 Y0)).trans_eq (by norm_num))
    have d23 : |(x 2-y 2)+(x 3-y 3)|≤2*d := (abs_add_le ..).trans ((add_le_add (D 2) (D 3)).trans_eq (by ring))
    have qy := prodB VY (by rw [abs_of_pos (by norm_num [heat] : 0<heat)]; rfl : |heat|≤31/50)
    rw [show f x-f y=a*(x 0-y 0)-y 0*(x 1-y 1)-(y 0*heat)*((x 2-y 2)+(x 3-y 3)) by unfold f a gasEnergy; ring]
    apply (abs_sub ..).trans
    apply (add_le_add ((abs_sub ..).trans (add_le_add (prodB ab (D 0)) (prodB VY (D 1)))) (prodB qy d23)).trans
    linarith only [d0]
  have sqx : |(x 0)^2|≤(11/10:ℝ)^2 := by simpa only [pow_two] using (prodB VX VX)
  have vplus:= (abs_add_le (x 0) (y 0)).trans (add_le_add VX VY)
  let flux (w : ProfilePoint):= (w 0)^2*w 3
  have fluxd : |flux x-flux y|≤(31/20)*d := by
    rw [show flux x-flux y=(x 0)^2*(x 3-y 3)+((x 0+y 0)*y 3)*(x 0-y 0) by unfold flux; ring]
    exact (abs_add_le ..).trans ((add_le_add (prodB sqx (D 3)) (prodB (prodB vplus JY) (D 0))).trans (by linarith only [d0]))
  let ig := ignition leftParam
  have igx : |ig (x 1)|≤1 := by
    unfold ig ignition; split_ifs with h
    · rw [abs_of_pos (Real.exp_pos _),Real.exp_le_one_iff]
      exact div_nonpos_of_nonpos_of_nonneg (by norm_num [leftParam]) (sub_nonneg.mpr h.le)
    · norm_num
  have igd := (PhaseTube.ignition_lip_base (x 1) (y 1)).trans (mul_le_mul_of_nonneg_left (D 1) (by norm_num))
  have rk0 := LeftArc.calibrated_rate_mem
  norm_num [encloses,BurntTightInputs.rateBox] at rk0
  have rk : |rate leftParam|≤10:=abs_le.mpr ⟨by linarith only [rk0.1],by linarith only [rk0.2]⟩
  let src (w : ProfilePoint):= rate leftParam*ig (w 1)*w 2
  have srcd : |src x-src y|≤15*d := by
    rw [show src x-src y=rate leftParam*(ig (x 1)*(x 2-y 2)+(ig (x 1)-ig (y 1))*y 2) by unfold src; ring]
    exact (prodB rk ((abs_add_le ..).trans (add_le_add (prodB igx (D 2)) (prodB igd ZY)))).trans (by linarith only [d0])
  rw [profileField_eq_components leftParam (show x 0≠0 by linarith only [x0]),
      profileField_eq_components leftParam (show y 0≠0 by linarith only [y0])]
  apply (pi_norm_le_iff_of_nonneg (by positivity : (0:ℝ)≤64*dist x y)).mpr
  intro k
  fin_cases k
  · change |gasMomentum (x 0) (x 1)/diffusivity -gasMomentum (y 0) (y 1)/diffusivity|≤64*d
    rw [←sub_div,abs_div, abs_of_pos (by norm_num [diffusivity] : 0<diffusivity)]; norm_num [diffusivity]; linarith only [mom,d0]
  · change |f x/diffusivity-f y/diffusivity|≤64*d
    rw [←sub_div,abs_div, abs_of_pos (by norm_num [diffusivity] : 0<diffusivity)]; norm_num [diffusivity]; linarith only [en,d0]
  · change |flux x/diffusivity-flux y/diffusivity|≤64*d
    rw [←sub_div,abs_div, abs_of_pos (by norm_num [diffusivity] : 0<diffusivity)]; norm_num [diffusivity]; linarith only [fluxd,d0]
  · change |src x-flux x/diffusivity-(src y-flux y/diffusivity)|≤64*d
    rw [show src x-flux x/diffusivity-(src y-flux y/diffusivity) = (src x-src y)-(flux x-flux y)/diffusivity by ring]
    apply (abs_sub ..).trans
    rw [abs_div, abs_of_pos (by norm_num [diffusivity] : 0<diffusivity)]; norm_num [diffusivity]; linarith only [fluxd,srcd,d0]

theorem hot_comparison (i : Fin 4) {x : ProfilePoint}
    (hx : ‖x-center (tailNode i)‖≤(radius (tailNode i):ℝ)) (p dp : ℝ → ProfilePoint)
    (hd : ∀ t∈Icc 0 (1/4:ℝ), HasDerivWithinAt p (dp t) (Icc 0 (1/4)) t)
    (win : ∀ t∈Icc 0 (1/4:ℝ), InPhysicalWindow (p t))
    {ε δ : ℝ} (start : ‖burntPoint+x-p 0‖≤δ)
    (resid : ∀ t∈Icc 0 (1/4:ℝ), ‖dp t-profileField leftParam (p t)‖≤ε)
    {t : ℝ} (ht : t∈Icc 0 (1/4:ℝ)) :
    ‖burntPoint+trajectory t x-p t‖ ≤ gronwallBound δ 64 ε t := by
  let Y s := burntPoint+trajectory s x
  let z s := Y s-p s
  have val:=last_four_valid i hx
  have der (s : ℝ) (hs : s∈Icc 0 (1/4:ℝ)) :
      HasDerivWithinAt z (profileField leftParam (Y s)-dp s) (Icc 0 (1/4:ℝ)) s :=
    ((val.2.1 s hs).const_add burntPoint).sub (hd s hs)
  have est (s : ℝ) (hs : s∈Icc 0 (1/4:ℝ)) :
      ‖profileField leftParam (Y s)-dp s‖≤64*‖z s‖+ε := by
    have lip := physical_lip64 (actual_physical_window i hx hs) (win s hs)
    rw [dist_eq_norm] at lip
    have re := resid s hs
    rw [norm_sub_rev] at re
    exact (show ‖profileField leftParam (Y s)-dp s‖ ≤ _ by
      simpa only [dist_eq_norm] using (dist_triangle (profileField leftParam (Y s)) (profileField leftParam (p s)) (dp s))).trans (add_le_add lip re)
  have ini : ‖z 0‖≤δ := by simpa only [z,Y,val.1] using start
  simpa only [sub_zero] using (norm_le_gronwallBound_of_norm_deriv_right_le
    (fun s hs => (der s hs).continuousWithinAt)
    (fun s hs => (der s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
    ini (fun s hs => est s (Ico_subset_Icc_self hs)) t ht)

theorem hot_endpoint (i : Fin 4) {x : ProfilePoint}
    (hx : ‖x-center (tailNode i)‖≤(radius (tailNode i):ℝ)) (p dp : ℝ → ProfilePoint)
    (hd : ∀ t∈Icc 0 (1/4:ℝ), HasDerivWithinAt p (dp t) (Icc 0 (1/4)) t)
    (win : ∀ t∈Icc 0 (1/4:ℝ), InPhysicalWindow (p t))
    (start : ‖burntPoint+x-p 0‖≤1/10^50)
    (resid : ∀ t∈Icc 0 (1/4:ℝ), ‖dp t-profileField leftParam (p t)‖≤5/10^24) :
    ‖burntPoint+trajectory (1/4) x-p (1/4)‖≤8/10^19 := by
  have g := hot_comparison i hx p dp hd win start resid (right_mem_Icc.mpr (by norm_num))
  rw [gronwallBound_of_K_ne_0 (by norm_num : (64:ℝ)≠0)] at g
  have ex : Real.exp ((64:ℝ)*(1/4)) ≤ 10^7 := by
    have chk : expCheck (NonemptyInterval.pure 1) (igInterval (2:ℚ) (68/25)) 2 9=true := by decide +kernel
    have h := (expCheck_sound chk (x:=((1:ℚ):ℝ)) ⟨le_rfl,le_rfl⟩).2
    norm_num [igInterval] at h
    rw [show (64:ℝ)*(1/4)=(16:ℕ)*1 by norm_num,Real.exp_nat_mul]
    exact (pow_le_pow_left₀ (Real.exp_pos _).le h 16).trans (by norm_num)
  linarith

#print axioms hot_endpoint
#print axioms physical_lip64
#print axioms actual_physical_window
end HopfSpec.VolumeFlow
