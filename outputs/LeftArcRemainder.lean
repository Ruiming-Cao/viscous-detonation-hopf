import HopfSpec.FastWeight

noncomputable section
open Set Metric
open scoped NNReal Interval Topology
namespace HopfSpec.LeftArc

private theorem close_jacobian {y : ProfilePoint} (hy : ‖y‖ ≤ 8/10^12) :
    ‖fderiv ℝ baseField y-baseMatrix‖ ≤ 2511/10^11 := by
  let r : ℝ := 81/10^13
  have l := base_remainder_lip (r := r) (by norm_num [r]) (by norm_num [r])
  have mem := mem_ball_zero_iff.mpr (hy.trans_lt (by norm_num [r] : (8/10^12:ℝ)<r))
  have v := norm_fderiv_le_of_lipschitzOn ℝ (closedBall_mem_nhds_of_mem mem) l
  have df := ((baseField_derivatives_on (r := 1/10000) (by norm_num) le_rfl).1 y
    (mem_closedBall_zero_iff.mpr (hy.trans (by norm_num)))).1
  rw [(df.hasFDerivAt.sub baseMatrix.hasFDerivAt).fderiv,Real.coe_toNNReal _ (by norm_num [r])] at v
  exact v.trans (by norm_num [r])

private theorem exp_four : Real.exp 4 ≤ 55 :=
  (expCheck_sound (I := NonemptyInterval.pure 4)
    (J := ⟨(0,55),by decide⟩) (m := 20) (n := 10) (by decide +kernel)
    (x := (4:ℝ)) ⟨by norm_num,by norm_num⟩).2

def quarter := Icc (0:ℝ) (1/4)

theorem quarter_subset : quarter ⊆ unitSegment :=
  fun _ ht => ⟨ht.1,ht.2.trans (by norm_num)⟩

/-- Compare any approximate trajectory to the constant burnt linearization,
    using its uniform differential residual on this quarter interval. -/
theorem compare_linear {u du v : ℝ → ProfilePoint} {ε : ℝ} (he : 0 ≤ ε)
    (hu : ∀ s ∈ quarter, HasDerivWithinAt u (du s) quarter s)
    (hv : solvesOn (fun _ => baseMatrix) v 0 1) (initial : u 0=v 0)
    (res : ∀ s ∈ quarter, ‖du s-baseMatrix (u s)‖ ≤ ε) {t : ℝ} (ht : t ∈ quarter) :
    ‖u t-v t‖ ≤ 4*ε := by
  let z s := u s-v s
  let dz s := du s-baseMatrix (v s)
  have hd s (hs : s ∈ quarter) : HasDerivWithinAt z (dz s) quarter s :=
    (hu s hs).sub ((hv s (quarter_subset hs)).mono quarter_subset)
  have bd s (hs : s ∈ quarter) : ‖dz s‖ ≤ 16*‖z s‖+ε := by
    have eqn : dz s=baseMatrix (z s)+(du s-baseMatrix (u s)) := by
      simp only [dz,z,map_sub]; abel
    rw [eqn]
    exact (norm_add_le _ _).trans (add_le_add ((baseMatrix.le_opNorm _).trans
      (mul_le_mul_of_nonneg_right baseMatrix_bound (norm_nonneg _))) (res s hs))
  have g := norm_le_gronwallBound_of_norm_deriv_right_le (fun s hs => (hd s hs).continuousWithinAt)
    (fun s hs => (hd s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
    (le_refl _) (fun s hs => bd s (Ico_subset_Icc_self hs)) t ht
  have z0 : z 0=0 := sub_eq_zero.mpr initial
  rw [sub_zero,gronwallBound_of_K_ne_0 (by norm_num : (16:ℝ)≠0),z0,norm_zero] at g
  dsimp only at g
  rw [zero_mul,zero_add] at g
  change ‖u t-v t‖ ≤ _ at g
  have et := (Real.exp_le_exp.mpr (show 16*t ≤ 4 by linarith only [ht.2])).trans exp_four
  linarith only [g,mul_le_mul_of_nonneg_left (sub_le_sub_right et 1) (div_nonneg he (by norm_num : (0:ℝ)≤16)),he]

theorem linear_reference : ∃ L : ℝ → StateOperator, L 0=ContinuousLinearMap.id ℝ ProfilePoint ∧
    ∀ h, solvesOn (fun _ => baseMatrix) (fun s => L s h) 0 1 := by
  obtain ⟨L,hL,_,eqn⟩ := unit_linear_flow_bound 16 (fun _ => baseMatrix)
    continuousOn_const (fun _ _ => baseMatrix_bound)
  exact ⟨L,hL,eqn⟩

/-- Both the state and its variation are compared to the same exact constant
    coefficient IVP. Its initial matrix is the identity. -/
theorem local_remainders {U : NodeEvolution} (flow : NodeFlow baseField U)
    {x : ProfilePoint} (hx : ‖x‖ ≤ 2/10^13) {V L : ℝ → StateOperator}
    (v0 : V 0=ContinuousLinearMap.id ℝ ProfilePoint)
    (veq : ∀ h, solvesOn (fun t v => fderiv ℝ baseField (U t x) v) (fun s => V s h) 0 1)
    (l0 : L 0=ContinuousLinearMap.id ℝ ProfilePoint)
    (leq : ∀ h, solvesOn (fun _ => baseMatrix) (fun s => L s h) 0 1)
    (size : ∀ s ∈ quarter, ‖U s x‖ ≤ 38*‖x‖) (vsize : ∀ s ∈ quarter, ‖V s‖ ≤ 71)
    {t : ℝ} (ht : t ∈ quarter) :
    ‖U t x-L t x‖ ≤ 1/250000*‖x‖ ∧ ‖V t-L t‖ ≤ 1/140000 := by
  have tube s (hs : s ∈ quarter) : ‖U s x‖ ≤ 8/10^12 := by linarith only [size s hs,hx]
  constructor
  · have g := compare_linear (u := fun s => U s x) (du := fun s => baseField (U s x))
      (ε := (3100*(8/10^12))*(38*‖x‖)) (by positivity)
      (fun s hs => (flow.trajectory x hx s (quarter_subset hs)).mono quarter_subset)
      (leq x) (by change U 0 x=L 0 x; rw [flow.initial,l0]; rfl)
      (fun s hs => (field_quadratic_at (tube s hs) (by norm_num)).trans
        (mul_le_mul_of_nonneg_left (size s hs) (by norm_num))) ht
    exact g.trans (by linarith only [norm_nonneg x])
  · apply ContinuousLinearMap.opNorm_le_bound _ (by norm_num)
    intro h
    have g := compare_linear (u := fun s => V s h)
      (du := fun s => fderiv ℝ baseField (U s x) (V s h))
      (ε := (2511/10^11)*(71*‖h‖)) (by positivity)
      (fun s hs => (veq h s (quarter_subset hs)).mono quarter_subset)
      (leq h) (by change V 0 h=L 0 h; rw [v0,l0]) (fun s hs => ?_) ht
    · exact g.trans (by linarith only [norm_nonneg h])
    · exact ((fderiv ℝ baseField (U s x)-baseMatrix).le_opNorm (V s h)).trans
        (mul_le_mul (close_jacobian (tube s hs)) (((V s).le_opNorm h).trans
          (mul_le_mul_of_nonneg_right (vsize s hs) (norm_nonneg h))) (norm_nonneg _) (by norm_num))

#print axioms compare_linear
#print axioms linear_reference
#print axioms local_remainders
end HopfSpec.LeftArc
