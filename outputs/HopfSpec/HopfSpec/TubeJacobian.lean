import HopfSpec.PhaseSensitivity

noncomputable section
open Set Metric Filter
open scoped Topology NNReal
namespace HopfSpec.PhaseTube

private abbrev outer := closedBall freshPoint (3/5:ℝ)

private theorem glue_lip (p q : ℝ) : |expNegInvGlue p-expNegInvGlue q|≤|p-q| := by
  have hd (x : ℝ) : HasDerivAt expNegInvGlue (x⁻¹^2*expNegInvGlue x) x := by
    simpa using expNegInvGlue.hasDerivAt_polynomial_eval_inv_mul 1 x
  have bd (x : ℝ) : ‖x⁻¹^2*expNegInvGlue x‖≤1 := by
    by_cases hx : x≤0
    · simp [expNegInvGlue.zero_of_nonpos hx]
    let t := x⁻¹
    have ht : 0≤t := inv_nonneg.mpr (not_le.mp hx).le
    have h : t≤(1+t/4)^2 := by nlinarith only [sq_nonneg (1-t/4)]
    have e : 1+t/4≤Real.exp (t/4) := by linarith only [Real.add_one_le_exp (t/4)]
    have b := (pow_le_pow_left₀ ht h 2).trans (pow_le_pow_left₀ (sq_nonneg _)
      (pow_le_pow_left₀ (by linarith only [ht]) e 2) 2)
    rw [←Real.exp_nat_mul,←Real.exp_nat_mul] at b
    norm_num at b
    rw [Real.norm_eq_abs,abs_of_nonneg (mul_nonneg (sq_nonneg _) (expNegInvGlue.nonneg _)),
      expNegInvGlue,if_neg hx,Real.exp_neg,←div_eq_mul_inv,div_le_iff₀ (Real.exp_pos _),one_mul]
    convert b using 2; ring
  simpa [Real.norm_eq_abs] using (convex_univ : Convex ℝ (univ : Set ℝ)).norm_image_sub_le_of_norm_hasDerivWithin_le
    (fun x _ => (hd x).hasDerivWithinAt) (fun x _ => bd x) (mem_univ q) (mem_univ p)

private theorem ignition_glue (v : ℝ) : ignition leftParam v=expNegInvGlue ((v-ignitionTemp)/leftParam) := by
  have a : 0<leftParam := by norm_num [leftParam]
  by_cases h : ignitionTemp<v
  · rw [ignition,if_pos h,expNegInvGlue,if_neg (not_le.mpr (div_pos (sub_pos.mpr h) a))]
    congr 1; rw [inv_div,neg_div]
  · rw [ignition,if_neg h,expNegInvGlue.zero_of_nonpos (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr (not_lt.mp h)) a.le)]

theorem ignition_lip_base (u v : ℝ) : |ignition leftParam u-ignition leftParam v|≤(2/5)*|u-v| := by
  rw [ignition_glue,ignition_glue]
  apply (glue_lip ..).trans
  rw [←sub_div,sub_sub_sub_cancel_right,abs_div,abs_of_pos (by norm_num [leftParam] : 0<leftParam)]
  unfold leftParam; linarith

private structure Estimate (f : ProfilePoint → ℝ) (B L : ℝ) : Prop where
  size : ∀ x∈outer, |f x|≤B
  osc : ∀ x∈outer, ∀ y∈outer, |f x-f y|≤L*dist x y

private theorem subEst {f g a b k l} (h : Estimate f a k) (j : Estimate g b l) :
    Estimate (fun x => f x-g x) (a+b) (k+l) := by
  constructor
  · intro x hx; exact (abs_sub ..).trans (add_le_add (h.size x hx) (j.size x hx))
  · intro x hx y hy
    rw [show f x-g x-(f y-g y)=(f x-f y)-(g x-g y) by ring,add_mul]
    exact (abs_sub ..).trans (add_le_add (h.osc x hx y hy) (j.osc x hx y hy))

private theorem mulEst {f g a b k l} (h : Estimate f a k) (j : Estimate g b l) :
    Estimate (fun x => f x*g x) (a*b) (a*l+b*k) := by
  constructor
  · intro x hx; rw [abs_mul]
    exact mul_le_mul (h.size x hx) (j.size x hx) (abs_nonneg _) ((abs_nonneg _).trans (h.size x hx))
  · intro x hx y hy
    rw [show f x*g x-f y*g y=f x*(g x-g y)+g y*(f x-f y) by ring]
    apply (abs_add_le ..).trans; rw [abs_mul,abs_mul,add_mul,mul_assoc,mul_assoc]
    exact add_le_add (mul_le_mul (h.size x hx) (j.osc x hx y hy) (abs_nonneg _) ((abs_nonneg _).trans (h.size x hx)))
      (mul_le_mul (j.size y hy) (h.osc x hx y hy) (abs_nonneg _) ((abs_nonneg _).trans (j.size y hy)))

private theorem scaleEst {f a k} (h : Estimate f a k) (c : ℝ) :
    Estimate (fun x => c*f x) (|c| * a) (|c| * k) := by
  constructor
  · intro x hx; rw [abs_mul]; gcongr; exact h.size x hx
  · intro x hx y hy; rw [←mul_sub,abs_mul,mul_assoc]; gcongr; exact h.osc x hx y hy

private theorem field_outer {x : ProfilePoint} (hx : x∈outer) :
    ‖F x‖≤50 ∧ ∀ y∈outer, ‖F x-F y‖≤200*dist x y := by
  let X (i : Fin 4) (w : ProfilePoint) := w i
  let off (i : Fin 4) (w : ProfilePoint) := w i-freshPoint i
  have offsets i : Estimate (off i) (3/5) 1 := by
    constructor
    · intro w hw; exact (dist_le_pi_dist w freshPoint i).trans hw
    · intro w _ y _; simpa [off,Real.dist_eq] using dist_le_pi_dist w y i
  have comp (i : Fin 4) {b : ℝ} (h : |freshPoint i|+3/5≤b) : Estimate (X i) b 1 := by
    constructor
    · intro w hw
      have e := (abs_add_le (off i w) (freshPoint i)).trans (add_le_add_right ((offsets i).size w hw) _)
      simp only [off,sub_add_cancel] at e
      exact e.trans (by linarith only [h])
    · intro w _ y _; simpa [X,Real.dist_eq] using dist_le_pi_dist w y i
  have vol := comp 0 (b := 8/5) (by norm_num [freshPoint])
  have fuel := comp 2 (b := 8/5) (by norm_num [freshPoint,Matrix.cons_val_two])
  have flux := comp 3 (b := 3/5) (by norm_num [freshPoint,Matrix.cons_val_three])
  have ig : Estimate (fun w => ignition leftParam (w 1)) (1/16) (2/5) := by
    constructor
    · intro w hw
      by_cases h : ignitionTemp<w 1
      · rw [ignition,if_pos h,abs_of_pos (Real.exp_pos _)]
        have g : -leftParam/(w 1-ignitionTemp)≤ -4 := by
          apply (div_le_iff₀ (sub_pos.mpr h)).2
          have v := (abs_le.mp ((offsets 1).size w hw)).2
          change w 1-freshEnergy≤3/5 at v
          unfold leftParam ignitionTemp; unfold freshEnergy at v; linarith
        apply (Real.exp_le_exp.mpr g).trans
        have b := pow_le_pow_left₀ (by norm_num : (0:ℝ)≤2)
          (show (2:ℝ)≤Real.exp 1 by linarith only [Real.add_one_le_exp (1:ℝ)]) 4
        norm_num at b
        rw [Real.exp_neg,←one_div]; exact one_div_le_one_div_of_le (by norm_num) b
      · simp [ignition,h]
    · intro w _ y _; exact (ignition_lip_base ..).trans (mul_le_mul_of_nonneg_left (dist_le_pi_dist w y 1) (by norm_num))
  let m (w : ProfilePoint) := 20*((-1)*(w 0*(off 0 w)) - gammaG*(off 1 w-freshEnergy*off 0 w))
  let e (w : ProfilePoint) := 20*(w 0*((1/2)*(off 0 w*off 0 w)-off 1 w
    -(gammaG*freshEnergy)*off 0 w-heat*(off 2 w-(-1)*w 3)))
  let j (w : ProfilePoint) := 20*((w 0*w 0)*w 3)
  let q (w : ProfilePoint) := rate leftParam*(ignition leftParam (w 1)*w 2)
  have hm := scaleEst (subEst (scaleEst (mulEst vol (offsets 0)) (-1))
    (scaleEst (subEst (offsets 1) (scaleEst (offsets 0) freshEnergy)) gammaG)) 20
  have he := scaleEst (mulEst vol (subEst (subEst (subEst (scaleEst (mulEst (offsets 0) (offsets 0)) (1/2))
    (offsets 1)) (scaleEst (offsets 0) (gammaG*freshEnergy)))
    (scaleEst (subEst (offsets 2) (scaleEst flux (-1))) heat))) 20
  have hj := scaleEst (mulEst (mulEst vol vol) flux) 20
  have hq := scaleEst (mulEst ig fuel) (rate leftParam)
  have hr : |rate leftParam|≤120 := abs_le.mpr ⟨by linarith only [(calibrated_rate_bounds (a := leftParam)
    ⟨le_rfl,by norm_num [leftParam,rightParam]⟩).1],base_rate_upper⟩
  have f_eq w (hw : w∈outer) : F w= ![m w,e w,j w,q w-j w] := by
    have v := (abs_le.mp ((offsets 0).size w hw)).1
    change -(3/5)≤w 0-1 at v
    rw [show F w=profileField leftParam w from rfl, profileField_eq_components _ (by linarith : w 0≠0)]
    funext i; fin_cases i <;>
      simp only [Matrix.cons_val_zero,Matrix.cons_val_one,Matrix.cons_val_two,Matrix.cons_val_three,m,e,j,q,off,
        show freshPoint 0=1 from rfl,show freshPoint 1=freshEnergy from rfl,show freshPoint 2=1 from rfl,
        gasMomentum,gasEnergy,diffusivity] <;> ring
  have hm' : Estimate m _ _ := hm
  have he' : Estimate e _ _ := he
  have hj' : Estimate j _ _ := hj
  have hqj := subEst hq hj'
  constructor
  · rw [f_eq x hx]; apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ)≤50)).2
    intro i; fin_cases i
    · exact (hm'.size x hx).trans (by norm_num [abs_div,abs_mul,gammaG,freshEnergy])
    · exact (he'.size x hx).trans (by norm_num [abs_div,abs_mul,gammaG,freshEnergy,heat])
    · exact (hj'.size x hx).trans (by norm_num)
    · exact (hqj.size x hx).trans (by norm_num; linarith only [hr])
  · intro y hy; rw [f_eq x hx,f_eq y hy]; apply (pi_norm_le_iff_of_nonneg (by positivity)).2
    intro i; fin_cases i
    · exact (hm'.osc x hx y hy).trans (mul_le_mul_of_nonneg_right (by norm_num [abs_div,abs_mul,gammaG,freshEnergy]) dist_nonneg)
    · exact (he'.osc x hx y hy).trans (mul_le_mul_of_nonneg_right (by norm_num [abs_div,abs_mul,gammaG,freshEnergy,heat]) dist_nonneg)
    · exact (hj'.osc x hx y hy).trans (mul_le_mul_of_nonneg_right (by norm_num) dist_nonneg)
    · exact (hqj.osc x hx y hy).trans (mul_le_mul_of_nonneg_right (by norm_num; linarith only [hr]) dist_nonneg)

theorem field_tube_bounds {x : ProfilePoint} (hx : x∈stateBall) :
    ‖F x‖≤50 ∧ ‖fderiv ℝ F x‖≤200 := by
  have mem : x∈ball freshPoint (3/5:ℝ) := lt_of_le_of_lt (show dist x freshPoint≤1/2 from hx) (by norm_num)
  refine ⟨(field_outer (ball_subset_closedBall mem)).1,?_⟩
  have l : LipschitzOnWith 200 F outer := LipschitzOnWith.of_dist_le_mul (fun x ax y ay => by
    simpa only [dist_eq_norm] using (field_outer ax).2 y ay)
  exact norm_fderiv_le_of_lipschitzOn ℝ (closedBall_mem_nhds_of_mem mem) l

end HopfSpec.PhaseTube
