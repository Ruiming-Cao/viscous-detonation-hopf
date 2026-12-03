import HopfSpec.FirstJoin

noncomputable section
open Set Metric
open scoped NNReal Topology Interval
namespace HopfSpec

/-- The diagonal shift retains the sign of the thermal damping term. -/
private def shiftedJac : Matrix (Fin 4) (Fin 4) ℝ :=
  let V := zndVolume 0
  let P := gammaG*freshEnergy
  let ν := diffusivity
  !![(1-2*V+P)/ν+2,-gammaG/ν,0,0;
      V*(V-1-P)/ν,-V/ν+2,-V*heat/ν,-V*heat/ν;
      0,0,2,V^2/ν;
      0,0,rate leftParam*ignition leftParam (zndTemperature 0),-V^2/ν+2]

private theorem shifted_apply (x : ProfilePoint) :
    baseMatrix x+ (2:ℝ) • x = shiftedJac.mulVec x := by
  change fderiv ℝ (profileField leftParam) burntPoint x+(2:ℝ) • x=_
  rw [burntJacobian_derivative]
  funext i
  fin_cases i <;> simp [shiftedJac,burntJacobian,Matrix.mulVec,dotProduct,Fin.sum_univ_four] <;> ring

theorem shifted_matrix_bound (x : ProfilePoint) :
    ‖baseMatrix x+(2:ℝ) • x‖ ≤ (161/10)*‖x‖ := by
  let V := zndVolume 0
  have v : 25601/100000 ≤ V ∧ V ≤ 25603/100000 := burntVolume_certified
  have ac : |V*(V-1-gammaG*freshEnergy)/diffusivity| ≤ 4 := by
    rw [abs_le]; norm_num [gammaG,freshEnergy,diffusivity]
    constructor <;> nlinarith only [v.1,v.2,sq_nonneg (V-1/4),
      mul_nonneg (show 0 ≤ 26/100-V by linarith only [v.2]) (show 0 ≤ 26/100+V by linarith only [v.1])]
  have am : |V^2/diffusivity| ≤ 2 := by
    rw [abs_le]; norm_num [diffusivity]
    constructor <;> nlinarith only [sq_nonneg V,mul_nonneg
      (show 0 ≤ 26/100-V by linarith only [v.2]) (show 0 ≤ 26/100+V by linarith only [v.1])]
  have kr := (calibrated_rate_bounds (show leftParam ∈ Icc leftParam rightParam from ⟨le_rfl,by norm_num [leftParam,rightParam]⟩)).1
  have ki := burntIgnition_certified (show leftParam ∈ Icc leftParam rightParam from ⟨le_rfl,by norm_num [leftParam,rightParam]⟩)
  have ak : |rate leftParam*ignition leftParam (zndTemperature 0)| ≤ 8 := by
    rw [abs_of_nonneg (mul_nonneg (by linarith only [kr]) (by linarith only [ki.1]))]
    exact (mul_le_mul base_rate_upper ki.2 (by linarith only [ki.1]) (by norm_num)).trans_eq (by norm_num)
  have row (i : Fin 4) : ∑ j, |shiftedJac i j| ≤ 161/10 := by
    rw [Fin.sum_univ_four]
    fin_cases i
    · change |(1-2*V+gammaG*freshEnergy)/diffusivity+2|+|-gammaG/diffusivity|+|0|+|0| ≤ _
      norm_num [gammaG,freshEnergy,diffusivity]
      rw [abs_of_nonneg (by linarith only [v.2])]
      linarith only [v.1]
    · change |V*(V-1-gammaG*freshEnergy)/diffusivity|+|-V/diffusivity+2|+|-V*heat/diffusivity|+|-V*heat/diffusivity| ≤ _
      have a : |-V/diffusivity+2| ≤ 32/10 := by
        rw [abs_le]; norm_num [diffusivity]; constructor <;> linarith only [v.1,v.2]
      have h : |-V*heat/diffusivity| ≤ 33/10 := by
        rw [abs_le]; norm_num [heat,diffusivity]; constructor <;> linarith only [v.1,v.2]
      linarith only [ac,a,h]
    · change |(0:ℝ)|+|0|+|2|+|V^2/diffusivity| ≤ _
      norm_num; linarith only [am]
    · change |(0:ℝ)|+|0|+|rate leftParam*ignition leftParam (zndTemperature 0)|+|-V^2/diffusivity+2| ≤ _
      have a := abs_add_le (-(V^2/diffusivity)) 2
      rw [abs_neg] at a
      rw [neg_div]
      norm_num at a ⊢
      linarith only [ak,am,a]
  rw [shifted_apply]
  apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
  intro i
  change |∑ j, shiftedJac i j*x j| ≤ _
  calc _ ≤ ∑ j, |shiftedJac i j*x j| := Finset.abs_sum_le_sum_abs _ _
       _ ≤ ∑ j, |shiftedJac i j| * ‖x‖ := Finset.sum_le_sum fun j _ => by
         rw [abs_mul]; exact mul_le_mul_of_nonneg_left (norm_le_pi_norm x j) (abs_nonneg _)
       _ ≤ _ := by rw [←Finset.sum_mul]; exact mul_le_mul_of_nonneg_right (row i) (norm_nonneg _)

private theorem shifted_field {x y : ProfilePoint}
    (hx : x ∈ closedBall 0 nodeFlowRadius) (hy : y ∈ closedBall 0 nodeFlowRadius) :
    ‖(baseField x-baseField y)+(2:ℝ) • (x-y)‖ ≤ (33/2)*‖x-y‖ := by
  have rem := (base_remainder_lip (r := nodeFlowRadius) (by norm_num [nodeFlowRadius])
    (by norm_num [nodeFlowRadius])).dist_le_mul x hx y hy
  simp only [dist_eq_norm,Real.coe_toNNReal _ (by norm_num [nodeFlowRadius] : 0 ≤ 3100*nodeFlowRadius)] at rem
  have eqn : (baseField x-baseField y)+(2:ℝ) • (x-y) =
      (baseMatrix (x-y)+(2:ℝ) • (x-y))+
      ((baseField x-baseMatrix x)-(baseField y-baseMatrix y)) := by rw [map_sub]; abel
  rw [eqn]
  refine (norm_add_le _ _).trans ((add_le_add (shifted_matrix_bound _) rem).trans ?_)
  rw [←add_mul]
  exact mul_le_mul_of_nonneg_right (by norm_num [nodeFlowRadius]) (norm_nonneg _)

theorem node_forward_comparison {u v : ℝ → ProfilePoint}
    (hu : solvesOn (fun _ => baseField) u 0 1) (hv : solvesOn (fun _ => baseField) v 0 1)
    (um : ∀ t ∈ unitSegment, u t ∈ closedBall 0 nodeFlowRadius)
    (vm : ∀ t ∈ unitSegment, v t ∈ closedBall 0 nodeFlowRadius) {t : ℝ} (ht : t ∈ unitSegment) :
    ‖u t-v t‖ ≤ Real.exp ((29/2)*t)*‖u 0-v 0‖ := by
  let z s := Real.exp (2*s) • (u s-v s)
  let dz s := Real.exp (2*s) • ((baseField (u s)-baseField (v s))+(2:ℝ) • (u s-v s))
  have hd s (hs : s ∈ unitSegment) : HasDerivWithinAt z (dz s) unitSegment s := by
    have d := (((hasDerivAt_id s).const_mul 2).exp.hasDerivWithinAt).smul ((hu s hs).sub (hv s hs))
    convert d using 1
    simp only [dz,id_eq,mul_one,smul_add,smul_smul]
  have bd s (hs : s ∈ unitSegment) : ‖dz s‖ ≤ (33/2)*‖z s‖+0 := by
    simp only [dz,z,norm_smul,Real.norm_eq_abs,abs_of_pos (Real.exp_pos _),add_zero]
    calc _ ≤ Real.exp (2*s)*((33/2)*‖u s-v s‖) :=
               mul_le_mul_of_nonneg_left (shifted_field (um s hs) (vm s hs)) (Real.exp_pos _).le
         _ = _ := by ring
  have gr := norm_le_gronwallBound_of_norm_deriv_right_le (fun s hs => (hd s hs).continuousWithinAt)
    (fun s hs => (hd s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
    (le_refl _) (fun s hs => bd s (Ico_subset_Icc_self hs)) t ht
  rw [gronwallBound_ε0,sub_zero] at gr
  simp only [z,mul_zero,Real.exp_zero,one_smul,norm_smul,Real.norm_eq_abs,abs_of_pos (Real.exp_pos _)] at gr
  apply le_of_mul_le_mul_left (a := Real.exp (2*t)) _ (Real.exp_pos _)
  calc _ ≤ _ := gr
       _ = _ := by rw [←mul_assoc,←Real.exp_add,show 2*t+(29/2)*t=(33/2)*t by ring,mul_comm]

theorem arc_gain {t : ℝ} (ht : t ∈ unitSegment) : Real.exp ((29/2)*t) ≤ 2000000 := by
  refine (Real.exp_le_exp.mpr (by linarith only [ht.2] : (29/2)*t ≤ 29/2)).trans ?_
  exact (expCheck_sound (I := NonemptyInterval.pure (29/2)) (J := ⟨(0,2000000),by decide⟩)
    (m := 20) (n := 10) (by decide +kernel) (x := (29/2:ℝ)) ⟨by norm_num,by norm_num⟩).2

theorem small_node_path {F : ProfilePoint → ProfilePoint} {U : NodeEvolution}
    (flow : NodeFlow F U) {x : ProfilePoint} (hx : ‖x‖ ≤ 2/10^13) {t : ℝ}
    (ht : t ∈ unitSegment) : U t x ∈ closedBall 0 nodeFlowRadius :=
  mem_closedBall_zero_iff.mpr ((flow.growth x hx t ht).trans
    ((mul_le_mul_of_nonneg_left hx (by norm_num : (0:ℝ) ≤ 30000000)).trans (by norm_num [nodeFlowRadius])))

theorem arc_forward_lip (d : FirstJoinData) {x y : ProfilePoint}
    (hx : ‖x‖ ≤ 2/10^13) (hy : ‖y‖ ≤ 2/10^13) {t : ℝ} (ht : t ∈ unitSegment) :
    ‖d.forward t x-d.forward t y‖ ≤ 2000000*‖x-y‖ := by
  simpa only [d.advance.initial] using (node_forward_comparison (d.advance.trajectory x hx)
    (d.advance.trajectory y hy) (fun _ hs => small_node_path d.advance hx hs)
    (fun _ hs => small_node_path d.advance hy hs) ht).trans
      (mul_le_mul_of_nonneg_right (arc_gain ht) (norm_nonneg _))

theorem arc_backward_separation (d : FirstJoinData) {x y : ProfilePoint}
    (hx : ‖x‖ ≤ 2/10^13) (hy : ‖y‖ ≤ 2/10^13) :
    ‖x-y‖ ≤ 2000000*‖d.back 1 x-d.back 1 y‖ := by
  have rev {q : ProfilePoint} (hq : ‖q‖ ≤ 2/10^13) :
      solvesOn (fun _ => baseField) (fun t => d.back (1-t) q) 0 1 := by
    simpa only [neg_neg] using reflect_unit_solution (d.retreat.trajectory q hq)
  have mem {q : ProfilePoint} (hq : ‖q‖ ≤ 2/10^13) t (ht : t ∈ unitSegment) :
      d.back (1-t) q ∈ closedBall 0 nodeFlowRadius :=
    small_node_path d.retreat hq (show 1-t ∈ unitSegment from ⟨by linarith only [ht.2],by linarith only [ht.1]⟩)
  have one : (1:ℝ) ∈ unitSegment := ⟨zero_le_one,le_rfl⟩
  have est := (node_forward_comparison (rev hx) (rev hy) (mem hx) (mem hy) one).trans
    (mul_le_mul_of_nonneg_right (arc_gain one) (norm_nonneg _))
  simpa only [sub_self,sub_zero,d.retreat.initial] using est

end HopfSpec
