import LeftQuarterFlow
import LeftArcRemainder

noncomputable section
open Set Metric
open scoped NNReal Topology
namespace HopfSpec.TransitionQuarter
open LeftArc

def entryRadius : ℝ := 6/10^12
private def R : ℝ := 1/5000

private theorem lip {r : ℝ} (hr : 0 ≤ r) (hs : r ≤ 1/4000) :
    LipschitzOnWith 17 baseField (closedBall 0 r) := by
  have h := (base_remainder_lip hr (hs.trans (by norm_num))).add baseMatrix.lipschitz.lipschitzOnWith
  apply LipschitzOnWith.of_dist_le_mul
  intro x hx y hy
  have d := h.dist_le_mul x hx y hy
  simp only [sub_add_cancel,Pi.add_apply] at d
  apply d.trans (mul_le_mul_of_nonneg_right _ dist_nonneg)
  rw [NNReal.coe_add,Real.coe_toNNReal _ (by positivity)]
  change 3100*r+‖baseMatrix‖ ≤ 17
  linarith only [hs,baseMatrix_bound]

private theorem smooth {x : ProfilePoint} (hx : ‖x‖ ≤ R) : ContDiffAt ℝ 3 baseField x := by
  have lo i := abs_le.mp ((norm_le_pi_norm x i).trans hx)
  have hv : 0 < (burntPoint+x) 0 := by
    change 0 < zndVolume 0+x 0
    linarith only [burntVolume_certified.1,(lo 0).1,show R=(1/5000:ℝ) from rfl]
  have ht : ignitionTemp < (burntPoint+x) 1 := by
    change ignitionTemp < zndTemperature 0+x 1
    unfold ignitionTemp
    linarith only [burntTemperature_certified.1,(lo 1).1,show R=(1/5000:ℝ) from rfl]
  exact (field_hot_smooth leftParam hv ht).comp x (contDiffAt_const.add contDiffAt_id)

private theorem regular :
    (∀ x ∈ closedBall (0:ProfilePoint) R, DifferentiableAt ℝ baseField x ∧ ‖fderiv ℝ baseField x‖ ≤ 17) ∧
    ∃ H : ℝ≥0, LipschitzOnWith H (fderiv ℝ baseField) (closedBall 0 R) := by
  have sm x (hx : x ∈ closedBall (0:ProfilePoint) R) := smooth (mem_closedBall_zero_iff.mp hx)
  constructor
  · intro x hx
    refine ⟨(sm x hx).differentiableAt (by norm_num),?_⟩
    exact norm_fderiv_le_of_lipschitzOn ℝ (closedBall_mem_nhds_of_mem (mem_ball_zero_iff.mpr
      ((mem_closedBall_zero_iff.mp hx).trans_lt (by norm_num [R] : R < 1/4000))))
      (lip (by norm_num) le_rfl)
  · have d x (hx : x ∈ closedBall (0:ProfilePoint) R) : ContDiffAt ℝ 2 (fderiv ℝ baseField) x :=
      (sm x hx).fderiv_right (by norm_num)
    obtain ⟨M,hM⟩ := (isCompact_closedBall (0 : ProfilePoint) R).exists_bound_of_continuousOn
      (f := fderiv ℝ (fderiv ℝ baseField)) (fun x hx => ((d x hx).fderiv_right (m := 1)
        (by norm_num)).continuousAt.continuousWithinAt)
    exact ⟨M.toNNReal,(convex_closedBall _ _).lipschitzOnWith_of_nnnorm_fderiv_le
      (fun x hx => (d x hx).differentiableAt (by norm_num)) (fun x hx =>
        NNReal.coe_le_coe.mp ((hM x hx).trans (Real.le_coe_toNNReal M)))⟩

structure WideFlow (U : NodeEvolution) : Prop where
  initial : ∀ x, U 0 x=x
  trajectory : ∀ x, ‖x‖ ≤ entryRadius → solvesOn (fun _ => baseField) (fun s => U s x) 0 1
  growth : ∀ x, ‖x‖ ≤ entryRadius → ∀ t ∈ unitSegment, ‖U t x‖ ≤ Real.exp (17*t)*‖x‖
  variation : ∀ x, ‖x‖ ≤ entryRadius → ∃ V : ℝ → StateOperator,
    V 0=ContinuousLinearMap.id ℝ ProfilePoint ∧
    (∀ t ∈ unitSegment, HasFDerivAt (U t) (V t) x ∧ ‖V t‖ ≤ Real.exp (17*t)) ∧
    ∀ h, solvesOn (fun t v => fderiv ℝ baseField (U t x) v) (fun t => V t h) 0 1

theorem exists_wide_flow : ∃ U : NodeEvolution, WideFlow U := by
  obtain ⟨U,init,pair,size,sol⟩ := unit_flow (F := fun _ => baseField) (K := 17)
    (by norm_num [R] : 0 ≤ R) (fun _ _ => lip (by norm_num [R]) (by norm_num [R]))
    (fun _ _ => continuousOn_const) (fun _ _ => baseField_zero)
  obtain ⟨bd,H,jac⟩ := regular
  have small {x : ProfilePoint} (hx : ‖x‖ ≤ entryRadius) : Real.exp 17*‖x‖ < R :=
    (mul_le_mul exp17_bound hx (norm_nonneg _) (by norm_num)).trans_lt (by norm_num [R,entryRadius])
  exact ⟨U,init,fun x hx => sol x (small hx).le,fun x _ t ht => size t ht x,
    fun _ hx => unit_flow_differential init pair size sol (fun y hy => (bd y hy).1)
      (fun y hy => (bd y hy).2) jac (small hx)⟩

theorem WideFlow.node {U : NodeEvolution} (flow : WideFlow U) : NodeFlow baseField U := by
  have small : (2/10^13:ℝ) ≤ entryRadius := by norm_num [entryRadius]
  have time t (ht : t ∈ unitSegment) : Real.exp (17*t) ≤ 30000000 :=
    (Real.exp_le_exp.mpr (by linarith only [ht.2] : 17*t ≤ 17)).trans exp17_bound
  refine ⟨flow.initial,fun x hx => flow.trajectory x (hx.trans small),fun x hx t ht =>
    (flow.growth _ (hx.trans small) _ ht).trans (mul_le_mul_of_nonneg_right (time _ ht) (norm_nonneg _)),?_⟩
  intro x hx
  obtain ⟨V,v0,vd,veq⟩ := flow.variation x (hx.trans small)
  exact ⟨V,v0,fun t ht => ⟨(vd t ht).1,(vd t ht).2.trans (time t ht)⟩,veq⟩

private theorem quarter_exp {t : ℝ} (ht : t∈quarter) : Real.exp (17*t) ≤ 71 :=
  (Real.exp_le_exp.mpr (by linarith only [ht.2] : 17*t≤17/4)).trans
    (expCheck_sound (I:=NonemptyInterval.pure (17/4)) (J:=⟨(0,71),by decide⟩)
      (m:=8) (n:=12) (by decide +kernel) (x:=(17/4:ℝ)) ⟨by norm_num,by norm_num⟩).2

theorem WideFlow.quarter_bounds {U : NodeEvolution} (flow : WideFlow U)
    {x : ProfilePoint} (hx : ‖x‖ ≤ entryRadius) {t : ℝ} (ht : t∈quarter) :
    ‖U t x‖ ≤ 71*‖x‖ ∧ HasFDerivAt (U t) (fderiv ℝ (U t) x) x ∧ ‖fderiv ℝ (U t) x‖ ≤ 71 := by
  obtain ⟨V,_,vd,_⟩ := flow.variation x hx
  have d := vd t (quarter_subset ht)
  rw [d.1.fderiv]
  exact ⟨(flow.growth x hx _ (quarter_subset ht)).trans
    (mul_le_mul_of_nonneg_right (quarter_exp ht) (norm_nonneg _)),d.1,d.2.trans (quarter_exp ht)⟩

#print axioms exists_wide_flow
#print axioms WideFlow.node
#print axioms WideFlow.quarter_bounds
end HopfSpec.TransitionQuarter
