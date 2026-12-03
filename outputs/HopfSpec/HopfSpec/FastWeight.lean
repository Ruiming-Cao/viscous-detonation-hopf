import HopfSpec.Upstream

noncomputable section
open Set Metric
open scoped NNReal Interval Topology
namespace HopfSpec

private def fastWeights : ProfilePoint := ![1,4,100,100]
def tangentWeight : ProfilePoint →L[ℝ] ProfilePoint :=
  LinearMap.toContinuousLinearMap (𝕜 := ℝ) {
    toFun := fun x i => fastWeights i*x i
    map_add' := by intro x y; funext i; simp [mul_add]
    map_smul' := by intro r x; funext i; simp; ring }

theorem tangent_weight_bounds (x : ProfilePoint) :
    ‖x‖ ≤ ‖tangentWeight x‖ ∧ ‖tangentWeight x‖ ≤ 100*‖x‖ := by
  have w (i : Fin 4) : 1 ≤ |fastWeights i| ∧ |fastWeights i| ≤ 100 := by
    fin_cases i <;> norm_num [fastWeights]
  constructor
  · apply (pi_norm_le_iff_of_nonneg (norm_nonneg _)).mpr
    intro i
    have h := norm_le_pi_norm (tangentWeight x) i
    change |fastWeights i*x i| ≤ _ at h
    rw [abs_mul] at h
    simpa only [one_mul,Real.norm_eq_abs] using
      (mul_le_mul_of_nonneg_right (w i).1 (abs_nonneg (x i))).trans h
  · apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
    intro i
    change |fastWeights i*x i| ≤ _
    rw [abs_mul]
    exact mul_le_mul (w i).2 (norm_le_pi_norm x i) (abs_nonneg _) (by norm_num)

private theorem coeffs {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) :
    10 ≤ b.A ∧ b.A ≤ 501/50 ∧ -6 ≤ b.D ∧ b.D ≤ -51/10 ∧
    -4 ≤ b.C ∧ b.C ≤ -3 ∧ b.k ≤ 8 := by
  let V := zndVolume 0
  have v : 25601/100000 ≤ V ∧ V ≤ 25603/100000 := burntVolume_certified
  have ent (i j : Fin 4) := congrArg (fun M : Matrix (Fin 4) (Fin 4) ℝ => M i j) hm
  have a := ent 0 0
  have d := ent 1 1
  have c := ent 1 0
  have k := ent 3 2
  change b.A=(1-2*V+gammaG*freshEnergy)/diffusivity at a
  change b.D= -V/diffusivity at d
  change b.C=V*(V-1-gammaG*freshEnergy)/diffusivity at c
  change b.k=rate leftParam*ignition leftParam (zndTemperature 0) at k
  norm_num [gammaG,freshEnergy,diffusivity] at a d c
  have ha : leftParam ∈ Icc leftParam rightParam := ⟨le_rfl,by norm_num [leftParam,rightParam]⟩
  refine ⟨by linarith only [a,v.2],by linarith only [a,v.1],by linarith only [d,v.2],
    by linarith only [d,v.1],?_,?_,?_⟩
  · nlinarith only [c,v.1,v.2,sq_nonneg (V-1/4)]
  · nlinarith only [c,v.1,v.2,mul_nonneg (show 0 ≤ 26/100-V by linarith only [v.2])
        (show 0 ≤ 26/100+V by linarith only [v.1])]
  · rw [k]
    exact (mul_le_mul base_rate_upper (burntIgnition_certified ha).2
      (by linarith only [(burntIgnition_certified ha).1]) (by norm_num)).trans (by norm_num)

theorem base_fast_rate_entry {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) : b.k ≤ 8 :=
  (coeffs hm).2.2.2.2.2.2

theorem fast_rate_lower {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) : 107/10 ≤ b.gp := by
  obtain ⟨a,au,d,_,_,c,_⟩ := coeffs hm
  have bd := burnt_block_bounds (show leftParam ∈ Icc leftParam rightParam from
    ⟨le_rfl,by norm_num [leftParam,rightParam]⟩) hm
  let t : ℝ := 107/10
  have pg : (t-b.gp)*(t-b.gn)=(t-b.A)*(t-b.D)+4*b.C := by
    rw [show (t-b.gp)*(t-b.gn)=t*t-t*(b.gp+b.gn)+b.gp*b.gn by ring,b.gas_sum,b.gas_prod,bd.bEq]; ring
  by_contra! h
  have u := mul_le_mul (show t-b.A ≤ 7/10 by dsimp [t]; linarith only [a])
    (show t-b.D ≤ 167/10 by dsimp [t]; linarith only [d])
    (show 0 ≤ t-b.D by dsimp [t]; linarith only [(coeffs hm).2.2.2.1]) (by norm_num)
  have v := mul_pos (show 0 < t-b.gp by dsimp [t]; linarith only [h])
    (show 0 < t-b.gn by dsimp [t]; linarith only [b.gn_neg])
  have upper := add_le_add u (mul_le_mul_of_nonneg_left c (by norm_num : (0:ℝ) ≤ 4))
  exact (not_lt_of_ge (upper.trans (by norm_num : (7/10:ℝ)*(167/10)+4*(-3) ≤ 0))) (pg ▸ v)

theorem weighted_gas_bound {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) :
    ‖tangentWeight (gasVector b)‖ ≤ 5 := by
  have bd := burnt_block_bounds (show leftParam ∈ Icc leftParam rightParam from
    ⟨le_rfl,by norm_num [leftParam,rightParam]⟩) hm
  have a : |4*(b.gp-b.A)| ≤ 5 := abs_le.mpr (by
    constructor <;> linarith only [(coeffs hm).1,(coeffs hm).2.1,(base_mode_separation hm).1,(base_mode_separation hm).2.1])
  apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ) ≤ 5)).mpr
  intro i
  rw [abs_mul] at a
  norm_num at a
  fin_cases i <;> simp [tangentWeight,fastWeights,gasVector,SaddleBlocks.chart,SaddleBlocks.fromModes,bd.bEq,Real.norm_eq_abs,a]
  norm_num

private def weightedMatrix (b : SaddleBlocks) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![b.A+6,b.B/4,0,0; 4*b.C,b.D+6,b.H/25,b.H/25;
     0,0,6,b.m; 0,0,b.k,6-b.m]

theorem weighted_fast_linear {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) (x : ProfilePoint) :
    ‖tangentWeight (baseMatrix x)+(6:ℝ) • tangentWeight x‖ ≤ (173/10)*‖tangentWeight x‖ := by
  have bd := burnt_block_bounds (show leftParam ∈ Icc leftParam rightParam from
    ⟨le_rfl,by norm_num [leftParam,rightParam]⟩) hm
  obtain ⟨a,au,d,du,c,cu,k⟩ := coeffs hm
  have row (i : Fin 4) : ∑ j, |weightedMatrix b i j| ≤ 173/10 := by
    rw [Fin.sum_univ_four]
    fin_cases i
    · change |b.A+6|+|b.B/4|+|0|+|0| ≤ _
      rw [bd.bEq,abs_of_nonneg (by linarith only [a] : 0 ≤ b.A+6)]
      norm_num; linarith only [au]
    · change |4*b.C|+|b.D+6|+|b.H/25|+|b.H/25| ≤ _
      rw [abs_of_nonpos (by linarith only [cu] : 4*b.C ≤ 0),abs_of_nonneg (by linarith only [d] : 0 ≤ b.D+6),abs_div]
      norm_num; linarith only [c,du,bd.hBound]
    · change |(0:ℝ)|+|0|+|6|+|b.m| ≤ _
      rw [abs_of_pos b.m_pos]; norm_num; linarith only [bd.mBounds.2]
    · change |(0:ℝ)|+|0|+|b.k|+|6-b.m| ≤ _
      have kp : 0 < b.k := pos_of_mul_pos_right (by nlinarith only [b.chem_prod,mul_neg_of_pos_of_neg b.rp_pos b.rn_neg] : 0 < b.m*b.k) b.m_pos.le
      rw [abs_of_pos kp,abs_of_nonneg (by linarith only [bd.mBounds.2] : 0 ≤ 6-b.m)]
      norm_num; linarith only [k,b.m_pos]
  have eqn : tangentWeight (baseMatrix x)+(6:ℝ) • tangentWeight x=(weightedMatrix b).mulVec (tangentWeight x) := by
    change tangentWeight (fderiv ℝ (profileField leftParam) burntPoint x)+_ = _
    rw [burntJacobian_derivative,←hm]
    funext i
    fin_cases i <;> simp [tangentWeight,fastWeights,weightedMatrix,SaddleBlocks.matrix,Matrix.mulVec,dotProduct,Fin.sum_univ_four] <;> ring
  rw [eqn]
  apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
  intro i
  change |∑ j, weightedMatrix b i j*tangentWeight x j| ≤ _
  calc _ ≤ ∑ j, |weightedMatrix b i j*tangentWeight x j| := Finset.abs_sum_le_sum_abs _ _
       _ ≤ ∑ j, |weightedMatrix b i j| * ‖tangentWeight x‖ := Finset.sum_le_sum fun j _ => by
         rw [abs_mul]; exact mul_le_mul_of_nonneg_left (norm_le_pi_norm (tangentWeight x) j) (abs_nonneg _)
       _ ≤ _ := by rw [←Finset.sum_mul]; exact mul_le_mul_of_nonneg_right (row i) (norm_nonneg _)

theorem fast_tube_jacobian {y : ProfilePoint} (hy : ‖y‖ ≤ 4/10^8) :
    ‖fderiv ℝ baseField y-baseMatrix‖ ≤ 155/10^6 := by
  let r : ℝ := 5/10^8
  have l := base_remainder_lip (r := r) (by norm_num [r]) (by norm_num [r])
  have mem := mem_ball_zero_iff.mpr (hy.trans_lt (by norm_num [r] : (4/10^8:ℝ)<r))
  have v := norm_fderiv_le_of_lipschitzOn ℝ (closedBall_mem_nhds_of_mem mem) l
  have df := ((baseField_derivatives_on (r := 1/10000) (by norm_num) le_rfl).1 y
    (mem_closedBall_zero_iff.mpr (hy.trans (by norm_num)))).1
  rw [(df.hasFDerivAt.sub baseMatrix.hasFDerivAt).fderiv,Real.coe_toNNReal _ (by norm_num [r])] at v
  exact v.trans (by norm_num [r])

theorem fast_tube_shift {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam)
    {y : ProfilePoint} (hy : ‖y‖ ≤ 4/10^8) (v : ProfilePoint) :
    ‖tangentWeight (fderiv ℝ baseField y v)+(6:ℝ) • tangentWeight v‖ ≤
      (b.gp+2/3+6)*‖tangentWeight v‖ := by
  let R := fderiv ℝ baseField y-baseMatrix
  have e : tangentWeight (fderiv ℝ baseField y v)+(6:ℝ) • tangentWeight v =
      (tangentWeight (baseMatrix v)+(6:ℝ) • tangentWeight v)+tangentWeight (R v) := by
    simp only [R,ContinuousLinearMap.sub_apply,map_sub]; abel
  have rv := (R.le_opNorm v).trans (mul_le_mul (fast_tube_jacobian hy) (tangent_weight_bounds v).1
    (norm_nonneg _) (by norm_num))
  rw [e]
  refine (norm_add_le _ _).trans ((add_le_add (weighted_fast_linear hm v)
    ((tangent_weight_bounds _).2.trans (mul_le_mul_of_nonneg_left rv (by norm_num)))).trans ?_)
  calc _ = (173/10+100*(155/10^6))*‖tangentWeight v‖ := by ring
       _ ≤ _ := mul_le_mul_of_nonneg_right (by linarith only [fast_rate_lower hm]) (norm_nonneg _)

end HopfSpec
