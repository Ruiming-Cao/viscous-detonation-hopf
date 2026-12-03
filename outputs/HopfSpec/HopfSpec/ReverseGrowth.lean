import HopfSpec.NodePropagation

noncomputable section
open Set Metric
open scoped NNReal Interval Topology
namespace HopfSpec

private def weights : ProfilePoint := ![1,1/4,1,1]
private def rescale : ProfilePoint →L[ℝ] ProfilePoint :=
  LinearMap.toContinuousLinearMap (𝕜 := ℝ) {
    toFun := fun x i => weights i*x i
    map_add' := by intro x y; funext i; simp [mul_add]
    map_smul' := by intro r x; funext i; simp; ring }

private theorem scale_le (x : ProfilePoint) : ‖rescale x‖ ≤ ‖x‖ := by
  apply (pi_norm_le_iff_of_nonneg (norm_nonneg _)).mpr
  intro i
  change |weights i*x i| ≤ _
  rw [abs_mul]
  have w : |weights i| ≤ 1 := by fin_cases i <;> norm_num [weights,abs_div]
  exact (mul_le_mul w (norm_le_pi_norm x i) (abs_nonneg _) zero_le_one).trans_eq (one_mul _)

private theorem unscale_le (x : ProfilePoint) : ‖x‖ ≤ 4*‖rescale x‖ := by
  apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
  intro i
  have h := norm_le_pi_norm (rescale x) i
  change |weights i*x i| ≤ _ at h
  rw [abs_mul] at h
  have l : (1/4:ℝ) ≤ |weights i| := by fin_cases i <;> norm_num [weights,abs_div]
  linarith only [mul_le_mul_of_nonneg_right l (abs_nonneg (x i)),h,Real.norm_eq_abs (x i)]

private def reverseMatrix : Matrix (Fin 4) (Fin 4) ℝ :=
  let V := zndVolume 0
  let P := gammaG*freshEnergy
  let ν := diffusivity
  !![11-(1-2*V+P)/ν,4*gammaG/ν,0,0;
      -(V*(V-1-P)/ν)/4,11+V/ν,(V*heat/ν)/4,(V*heat/ν)/4;
      0,0,11,-(V^2/ν);
      0,0,-(rate leftParam*ignition leftParam (zndTemperature 0)),11+V^2/ν]

private theorem reverse_apply (x : ProfilePoint) :
    rescale (-baseMatrix x)+(11:ℝ) • rescale x=reverseMatrix.mulVec (rescale x) := by
  change rescale (-(fderiv ℝ (profileField leftParam) burntPoint x)) + _=_
  rw [burntJacobian_derivative]
  funext i
  fin_cases i <;> simp [rescale,weights,reverseMatrix,burntJacobian,Matrix.mulVec,dotProduct,Fin.sum_univ_four] <;> ring

private theorem reverse_linear (x : ProfilePoint) :
    ‖rescale (-baseMatrix x)+(11:ℝ) • rescale x‖ ≤ 21*‖rescale x‖ := by
  let V := zndVolume 0
  have v : 25601/100000 ≤ V ∧ V ≤ 25603/100000 := burntVolume_certified
  have ha : leftParam ∈ Icc leftParam rightParam := ⟨le_rfl,by norm_num [leftParam,rightParam]⟩
  have sq : 0 ≤ V^2/diffusivity ∧ V^2/diffusivity ≤ 2 := by
    norm_num [diffusivity]
    constructor <;> nlinarith only [sq_nonneg V,
      mul_nonneg (show 0 ≤ 26/100-V by linarith only [v.2]) (show 0 ≤ 26/100+V by linarith only [v.1])]
  have ki := burntIgnition_certified ha
  have k : |rate leftParam*ignition leftParam (zndTemperature 0)| ≤ 8 := by
    rw [abs_of_nonneg (mul_nonneg (by linarith only [(calibrated_rate_bounds ha).1]) (by linarith only [ki.1]))]
    exact (mul_le_mul base_rate_upper ki.2 (by linarith only [ki.1]) (by norm_num)).trans (by norm_num)
  have row (i : Fin 4) : ∑ j, |reverseMatrix i j| ≤ 21 := by
    rw [Fin.sum_univ_four]
    fin_cases i
    · change |11-(1-2*V+gammaG*freshEnergy)/diffusivity|+|4*gammaG/diffusivity|+|0|+|0| ≤ _
      norm_num [gammaG,freshEnergy,diffusivity]
      rw [abs_of_nonneg (by linarith only [v.1])]
      linarith only [v.2]
    · change |-(V*(V-1-gammaG*freshEnergy)/diffusivity)/4|+|11+V/diffusivity|+
        |V*heat/diffusivity/4|+|V*heat/diffusivity/4| ≤ _
      have a : |-(V*(V-1-gammaG*freshEnergy)/diffusivity)/4| ≤ 1 := by
        rw [abs_le]; norm_num [gammaG,freshEnergy,diffusivity]; constructor <;>
          nlinarith only [v.1,v.2,sq_nonneg (V-1/4),
            mul_nonneg (show 0 ≤ 26/100-V by linarith only [v.2]) (show 0 ≤ 26/100+V by linarith only [v.1])]
      have b : |11+V/diffusivity| ≤ 17 := by rw [abs_le]; norm_num [diffusivity]; constructor <;> linarith only [v.1,v.2]
      have c : |V*heat/diffusivity/4| ≤ 1 := by rw [abs_le]; norm_num [heat,diffusivity]; constructor <;> linarith only [v.1,v.2]
      linarith only [a,b,c]
    · change |(0:ℝ)|+|0|+|11|+|-(V^2/diffusivity)| ≤ _
      rw [abs_neg,abs_of_nonneg sq.1]; norm_num; linarith only [sq.2]
    · change |(0:ℝ)|+|0|+|-(rate leftParam*ignition leftParam (zndTemperature 0))|+|11+V^2/diffusivity| ≤ _
      rw [abs_neg,abs_of_nonneg (by linarith only [sq.1] : 0 ≤ 11+V^2/diffusivity)]
      simp only [abs_zero,zero_add]; linarith only [sq.2,k]
  rw [reverse_apply]
  apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
  intro i
  change |∑ j, reverseMatrix i j*rescale x j| ≤ _
  calc _ ≤ ∑ j, |reverseMatrix i j*rescale x j| := Finset.abs_sum_le_sum_abs _ _
       _ ≤ ∑ j, |reverseMatrix i j| * ‖rescale x‖ := Finset.sum_le_sum fun j _ => by
         rw [abs_mul]; exact mul_le_mul_of_nonneg_left (norm_le_pi_norm (rescale x) j) (abs_nonneg _)
       _ ≤ _ := by rw [←Finset.sum_mul]; exact mul_le_mul_of_nonneg_right (row i) (norm_nonneg _)

theorem field_quadratic_at {x : ProfilePoint} {r : ℝ} (h : ‖x‖ ≤ r) (s : r ≤ 1/100) :
    ‖baseField x-baseMatrix x‖ ≤ (3100*r)*‖x‖ := by
  have r0 := (norm_nonneg x).trans h
  have e := (base_remainder_lip r0 s).dist_le_mul x (mem_closedBall_zero_iff.mpr h) 0 (mem_closedBall_self r0)
  simpa only [baseField_zero,map_zero,sub_zero,dist_zero_right,
    Real.coe_toNNReal _ (mul_nonneg (by norm_num : (0:ℝ) ≤ 3100) r0)] using e

private theorem reverse_field {x : ProfilePoint} (hx : x ∈ closedBall 0 nodeFlowRadius) :
    ‖rescale (-baseField x)+(11:ℝ) • rescale x‖ ≤ 22*‖rescale x‖ := by
  have rem := field_quadratic_at (mem_closedBall_zero_iff.mp hx) (by norm_num [nodeFlowRadius])
  have eqn : rescale (-baseField x)+(11:ℝ) • rescale x =
      (rescale (-baseMatrix x)+(11:ℝ) • rescale x)-rescale (baseField x-baseMatrix x) := by
    simp only [map_neg,map_sub]; abel
  rw [eqn]
  have bound := (scale_le _).trans (rem.trans (mul_le_mul_of_nonneg_left (unscale_le x) (by norm_num [nodeFlowRadius])))
  exact (norm_sub_le _ _).trans ((add_le_add (reverse_linear _) bound).trans (by
    dsimp [nodeFlowRadius]; linarith only [norm_nonneg (rescale x)]))

theorem node_backward_growth (d : FirstJoinData) {q : ProfilePoint} (hq : ‖q‖ ≤ 2/10^13)
    {t : ℝ} (ht : t ∈ unitSegment) : ‖d.back t q‖ ≤ 240000*‖q‖ := by
  let u s := d.back s q
  let z s := Real.exp (11*s) • rescale (u s)
  let dz s := Real.exp (11*s) • (rescale (-baseField (u s))+(11:ℝ) • rescale (u s))
  have hd s (hs : s ∈ unitSegment) : HasDerivWithinAt z (dz s) unitSegment s := by
    have x := rescale.hasFDerivAt.comp_hasDerivWithinAt s (d.retreat.trajectory q hq s hs)
    have dr := (((hasDerivAt_id s).const_mul 11).exp.hasDerivWithinAt).smul x
    convert dr using 1
    simp only [dz,u,id_eq,mul_one,smul_add,smul_smul,Function.comp_apply]
  have bd s (hs : s ∈ unitSegment) : ‖dz s‖ ≤ 22*‖z s‖+0 := by
    simp only [dz,z,norm_smul,Real.norm_eq_abs,abs_of_pos (Real.exp_pos _),add_zero]
    calc _ ≤ Real.exp (11*s)*(22*‖rescale (u s)‖) :=
              mul_le_mul_of_nonneg_left (reverse_field (small_node_path d.retreat hq hs)) (Real.exp_pos _).le
         _ = _ := by ring
  have gr := norm_le_gronwallBound_of_norm_deriv_right_le (fun s hs => (hd s hs).continuousWithinAt)
    (fun s hs => (hd s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
    (le_refl _) (fun s hs => bd s (Ico_subset_Icc_self hs)) t ht
  rw [gronwallBound_ε0,sub_zero] at gr
  simp only [z,u,mul_zero,Real.exp_zero,one_smul,norm_smul,Real.norm_eq_abs,abs_of_pos (Real.exp_pos _),d.retreat.initial] at gr
  have e : Real.exp (11*t) ≤ 60000 := (Real.exp_le_exp.mpr (by linarith only [ht.2] : 11*t ≤ 11)).trans
    (expCheck_sound (I := NonemptyInterval.pure 11) (J := ⟨(0,60000),by decide⟩) (m := 16) (n := 10) (by decide +kernel)
      (x := (11:ℝ)) ⟨by norm_num,by norm_num⟩).2
  have result : ‖rescale (u t)‖ ≤ Real.exp (11*t)*‖rescale q‖ := by
    apply le_of_mul_le_mul_left (a := Real.exp (11*t)) _ (Real.exp_pos _)
    calc _ ≤ _ := gr
         _ = _ := by rw [←mul_assoc,←Real.exp_add,show 11*t+11*t=22*t by ring,mul_comm]
  exact (unscale_le _).trans ((mul_le_mul_of_nonneg_left (result.trans
    (mul_le_mul e (scale_le q) (norm_nonneg _) (by norm_num))) (by norm_num : (0:ℝ) ≤ 4)).trans (by ring_nf; rfl))

end HopfSpec
