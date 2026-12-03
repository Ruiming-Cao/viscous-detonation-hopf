import HopfSpec.LinearTailReference
import HopfSpec.BurntTraceIncrements

noncomputable section
open Set Metric
open scoped NNReal
namespace HopfSpec
set_option maxHeartbeats 1000000

def tailNonlinear (a : ℝ) (b : SaddleBlocks) (x : ProfilePoint) : ProfilePoint :=
  let e := b.chart burntScale_pos.ne'
  e.symm (burntRemainder a (e x))

theorem chart_residual_split {a : ℝ} {b : SaddleBlocks} (hm : b.matrix=burntJacobian a)
    (x : ProfilePoint) : chartResidual a (b.chart burntScale_pos.ne') b.speeds x =
      tailCoupling b x + tailNonlinear a b x := by
  let e := b.chart burntScale_pos.ne'
  have h : e.symm ((burntJacobian a).mulVec (e x)) = modalPart b.speeds x + tailCoupling b x := by
    rw [←hm,b.conjugacy burntScale_pos.ne']
    exact e.symm_apply_apply _
  change e.symm (profileField a (burntPoint+e x))-modalPart b.speeds x =
    tailCoupling b x + e.symm (profileField a (burntPoint+e x) - (burntJacobian a).mulVec (e x))
  rw [map_sub,h]
  abel

theorem tail_nonlinear_lip {a : ℝ} (ha : a ∈ Icc leftParam rightParam)
    {b : SaddleBlocks} (hm : b.matrix=burntJacobian a) {r : ℝ} (hr : 0 ≤ r) (hs : r ≤ burntRadius)
    {x y : ProfilePoint} (hx : ‖x‖ ≤ r) (hy : ‖y‖ ≤ r) :
    ‖tailNonlinear a b x - tailNonlinear a b y‖ ≤ (3*10^16*r)*‖x-y‖ := by
  let e := b.chart burntScale_pos.ne'
  have bounds := burnt_chart_constants (burnt_block_bounds ha hm)
  have op z : ‖e z‖ ≤ 100*‖z‖ := (e.toContinuousLinearMap.le_opNorm z).trans
    (mul_le_mul_of_nonneg_right bounds.2.2.1 (norm_nonneg _))
  have emb z (hz : ‖z‖ ≤ r) : e z ∈ closedBall 0 (100*r) := mem_closedBall_zero_iff.mpr
    ((op z).trans (mul_le_mul_of_nonneg_left hz (by norm_num)))
  have hpos : 0 ≤ 100*r := by positivity
  have hsmall : 100*r ≤ 1/100 := by unfold burntRadius at hs; linarith only [hs]
  have lip := (burnt_remainder_lipschitz ha hpos hsmall).dist_le_mul _ (emb x hx) _ (emb y hy)
  rw [Real.coe_toNNReal _ (by positivity),dist_eq_norm,dist_eq_norm,←map_sub] at lip
  have kr := calibrated_rate_bounds ha
  have hk : |rate a| ≤ 2250 := by rw [abs_of_nonneg (by linarith only [kr.1])]; exact kr.2
  have er := lip.trans (mul_le_mul (mul_le_mul_of_nonneg_right (by linarith only [hk] :
      200+24*|rate a| ≤ 200+24*2250) hpos) (op (x-y)) (norm_nonneg _) (by positivity))
  let z := burntRemainder a (e x)-burntRemainder a (e y)
  change ‖e.symm (burntRemainder a (e x))-e.symm (burntRemainder a (e y))‖ ≤ _
  rw [←map_sub]
  refine (e.symm.toContinuousLinearMap.le_opNorm z).trans
    ((mul_le_mul bounds.2.2.2 er (norm_nonneg _) (by norm_num)).trans ?_)
  nlinarith only [mul_nonneg hr (norm_nonneg (x-y))]

/-- At the cutoff the two freely prescribed components have zero defect. -/
def tailErrorGain (t : ℝ) : ℝ := if t=0 then 2*10^17 else 3*10^20

theorem tailErrorGain_nonneg (t : ℝ) : 0 ≤ tailErrorGain t := by
  unfold tailErrorGain
  split <;> norm_num

theorem tailErrorGain_le (t : ℝ) : tailErrorGain t ≤ 3*10^20 := by
  unfold tailErrorGain
  split <;> norm_num

/-- Uniform two-point estimate. Comparing two nonlinear solutions and the
linear solution for the difference cancels the incoming boundary data exactly. -/
theorem tail_pair_linear_error {a : ℝ} (ha : a ∈ Icc leftParam rightParam)
    {b : SaddleBlocks} (hm : b.matrix=burntJacobian a)
    {x y : ℝ → ProfilePoint} {p q : CutoffPoint} {r : ℝ} (hr : 0 ≤ r) (hs : 2*r ≤ burntRadius)
    (eqx : ∀ t ≥ 0, HasDerivWithinAt x
      (-(modalPart b.speeds (x t)+chartResidual a (b.chart burntScale_pos.ne') b.speeds (x t))) (Ici 0) t)
    (eqy : ∀ t ≥ 0, HasDerivWithinAt y
      (-(modalPart b.speeds (y t)+chartResidual a (b.chart burntScale_pos.ne') b.speeds (y t))) (Ici 0) t)
    (bx : ∀ t ≥ 0, ‖x t‖ ≤ 2*r) (by' : ∀ t ≥ 0, ‖y t‖ ≤ 2*r)
    (diff : ∀ t ≥ 0, ‖x t-y t‖ ≤ 2*‖p-q‖)
    (data : x 0 0=p 0 ∧ x 0 2=p 1 ∧ y 0 0=q 0 ∧ y 0 2=q 1) :
    ∀ t ≥ 0, ‖(x t-y t)-linearTail b t (p-q)‖ ≤ (tailErrorGain t*r)*‖p-q‖ := by
  let L t := linearTail b t (p-q)
  let z t := (x t-y t)-L t
  let Q := tailNonlinear a b
  let f t := tailCoupling b (z t) + (Q (x t)-Q (y t))
  have bounds := burnt_chart_constants (burnt_block_bounds ha hm)
  have cb t (ht : 0 ≤ t) : ‖tailCoupling b (z t)‖ ≤ ‖z t‖/8000 := by
    change ‖burntScale • b.mixing (z t)‖ ≤ _
    rw [norm_smul,Real.norm_eq_abs,abs_of_pos burntScale_pos]
    have h := (b.mixing_le (z t)).trans (mul_le_mul_of_nonneg_right bounds.2.1 (norm_nonneg _))
    unfold burntScale
    linarith only [h,norm_nonneg (z t)]
  have force t (ht : 0 ≤ t) : ‖f t‖ ≤ ‖z t‖/8000 + (12*10^16*r)*‖p-q‖ := by
    have h := tail_nonlinear_lip ha hm (mul_nonneg (by norm_num) hr) hs (bx t ht) (by' t ht)
    have bd := h.trans (mul_le_mul_of_nonneg_left (diff t ht) (show 0 ≤ 3*10^16*(2*r) by positivity))
    refine (norm_add_le _ _).trans (add_le_add (cb t ht) ?_)
    exact bd.trans_eq (by ring)
  have eqn t (ht : 0 ≤ t) : HasDerivWithinAt z (-(modalPart b.speeds (z t)+f t)) (Ici 0) t := by
    convert ((eqx t ht).sub (eqy t ht)).sub (linearTail_deriv b (p-q) t).hasDerivWithinAt using 1
    rw [chart_residual_split hm,chart_residual_split hm]
    dsimp only [z,f,L,Q]
    rw [map_sub,map_sub]
    funext i
    simp [modalPart,mul_sub]
    ring
  have cx : ContinuousOn x (Ici (0:ℝ)) := fun t h => (eqx t h).continuousWithinAt
  have cy : ContinuousOn y (Ici (0:ℝ)) := fun t h => (eqy t h).continuousWithinAt
  have cl : Continuous L := continuous_iff_continuousAt.mpr fun t => (linearTail_deriv b (p-q) t).continuousAt
  have nq : LipschitzOnWith (Real.toNNReal (3*10^16*(2*r))) Q (closedBall 0 (2*r)) := by
    apply LipschitzOnWith.of_dist_le_mul
    intro x hx y hy
    rw [Real.coe_toNNReal _ (by positivity),dist_eq_norm,dist_eq_norm]
    exact tail_nonlinear_lip ha hm (by positivity) hs (mem_closedBall_zero_iff.mp hx) (mem_closedBall_zero_iff.mp hy)
  have cf : ContinuousOn f (Ici (0:ℝ)) :=
    ((tailCoupling b).continuous.comp_continuousOn ((cx.sub cy).sub cl.continuousOn)).add
      ((nq.continuousOn.comp cx (fun t h => mem_closedBall_zero_iff.mpr (bx t h))).sub
        (nq.continuousOn.comp cy (fun t h => mem_closedBall_zero_iff.mpr (by' t h))))
  obtain ⟨B,hB⟩ := linearTail_bounded b (p-q)
  have bound t (ht : 0 ≤ t) : ‖z t‖ ≤ 2*‖p-q‖+B := (norm_sub_le _ _).trans (add_le_add (diff t ht) (hB t ht))
  have init i (pos : 0 < b.speeds i) : z 0 i=0 := by
    dsimp only [z,L]
    rw [linearTail_initial]
    fin_cases i
    · change x 0 0-y 0 0-(p 0-q 0)=0
      rw [data.1,data.2.2.1,sub_self]
    · exact ((not_lt_of_ge b.gn_neg.le) pos).elim
    · change x 0 2-y 0 2-(p 1-q 1)=0
      rw [data.2.1,data.2.2.2,sub_self]
    · exact ((not_lt_of_ge b.rn_neg.le) pos).elim
  have gap i : 1/1000 ≤ |b.speeds i| := by
    have d := burnt_block_bounds ha hm
    fin_cases i
    · change 1/1000 ≤ |b.gp|; rw [abs_of_pos b.gp_pos]; linarith only [d.gasPlus.1]
    · change 1/1000 ≤ |b.gn|; rw [abs_of_neg b.gn_neg]; linarith only [d.gasMinus.2]
    · change 1/1000 ≤ |b.rp|; rw [abs_of_pos b.rp_pos]; exact d.fuelPlus.1
    · change 1/1000 ≤ |b.rn|; rw [abs_of_neg b.rn_neg]; linarith only [d.fuelMinus.2]
  have allTimes t (ht : 0 ≤ t) : ‖z t‖ ≤ 3*10^20*r*‖p-q‖ := by
    refine (perron_defect_bound gap cf eqn bound force init (by positivity) t ht).trans ?_
    nlinarith only [mul_nonneg hr (norm_nonneg (p-q))]
  intro t ht
  by_cases eq : t=0
  · subst t
    change ‖z 0‖ ≤ _
    simp only [tailErrorGain,if_pos rfl]
    have lowForce t (ht : 0 ≤ t) : ‖f t‖ ≤ 2*10^17*r*‖p-q‖ := by
      nlinarith only [force t ht,allTimes t ht,mul_nonneg hr (norm_nonneg (p-q))]
    have negBound {i} (hi : b.speeds i ≤ -1) :=
      perron_negative_component hi cf eqn bound lowForce 0 le_rfl
    apply (pi_norm_le_iff_of_nonneg (by positivity : 0 ≤ 2*10^17*r*‖p-q‖)).mpr
    intro i
    fin_cases i
    · change ‖z 0 0‖ ≤ _
      rw [init 0 b.gp_pos,norm_zero]; positivity
    · exact negBound (i := 1) (burnt_block_bounds ha hm).gasMinus.2
    · change ‖z 0 2‖ ≤ _
      rw [init 2 b.rp_pos,norm_zero]; positivity
    · exact negBound (i := 3) (burnt_block_bounds ha hm).fuelMinus.2
  · simpa only [tailErrorGain,if_neg eq] using allTimes t ht

end HopfSpec
