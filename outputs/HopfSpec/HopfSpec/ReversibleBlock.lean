import HopfSpec.FirstBlock
import HopfSpec.NodeCandidate

noncomputable section
open Set Metric
open scoped NNReal Topology
namespace HopfSpec

def nodeFlowRadius : ℝ := (1/10000)/2

abbrev NodeEvolution := ℝ → ProfilePoint → ProfilePoint

structure NodeFlow (F : ProfilePoint → ProfilePoint) (U : NodeEvolution) : Prop where
  initial : ∀ x, U 0 x = x
  trajectory : ∀ x, ‖x‖ ≤ 2/10^13 →
    solvesOn (fun _ => F) (fun t => U t x) 0 1
  growth : ∀ x, ‖x‖ ≤ 2/10^13 → ∀ t ∈ unitSegment, ‖U t x‖ ≤ 30000000*‖x‖
  variation : ∀ x, ‖x‖ ≤ 2/10^13 → ∃ V : ℝ → StateOperator,
    V 0 = ContinuousLinearMap.id ℝ ProfilePoint ∧
    (∀ t ∈ unitSegment, HasFDerivAt (U t) (V t) x ∧ ‖V t‖ ≤ 30000000) ∧
    ∀ h, solvesOn (fun t v => fderiv ℝ F (U t x) v) (fun t => V t h) 0 1

private theorem build_node_flow {F : ProfilePoint → ProfilePoint} (zero : F 0=0)
    (lip : LipschitzOnWith 17 F (closedBall 0 nodeFlowRadius))
    (bd : ∀ x ∈ closedBall 0 nodeFlowRadius,
      DifferentiableAt ℝ F x ∧ ‖fderiv ℝ F x‖ ≤ 17)
    {H : ℝ≥0} (jac : LipschitzOnWith H (fderiv ℝ F) (closedBall 0 nodeFlowRadius)) :
    ∃ U, NodeFlow F U := by
  obtain ⟨U,init,pair,size,sol⟩ := unit_flow (F := fun _ => F) (K := 17)
    (by norm_num [nodeFlowRadius]) (fun _ _ => lip) (fun _ _ => continuousOn_const)
    (fun _ _ => zero)
  have small {x : ProfilePoint} (hx : ‖x‖ ≤ 2/10^13) : Real.exp 17*‖x‖ < nodeFlowRadius :=
    (mul_le_mul exp17_bound hx (norm_nonneg _) (by norm_num)).trans_lt (by norm_num [nodeFlowRadius])
  have time t (ht : t ∈ unitSegment) : Real.exp (17*t) ≤ 30000000 :=
    (Real.exp_le_exp.mpr (by linarith only [ht.2] : 17*t ≤ 17)).trans exp17_bound
  refine ⟨U,init,fun x hx => sol x (small hx).le,fun x _ t ht =>
    (size t ht x).trans (mul_le_mul_of_nonneg_right (time t ht) (norm_nonneg x)),?_⟩
  intro x hx
  obtain ⟨V,v0,d,vEq⟩ := unit_flow_differential init pair size sol
    (fun z hz => (bd z hz).1) (fun z hz => (bd z hz).2) jac (small hx)
  exact ⟨V,v0,fun t ht => ⟨(d t ht).1,(d t ht).2.trans (time t ht)⟩,vEq⟩

private theorem node_lip : LipschitzOnWith 17 baseField (closedBall 0 nodeFlowRadius) :=
  baseField_lip_on (by norm_num [nodeFlowRadius]) (by norm_num [nodeFlowRadius])

theorem signed_node_flows :
    (∃ U, NodeFlow baseField U) ∧ (∃ B, NodeFlow (fun x => -baseField x) B) := by
  obtain ⟨bd,H,jac⟩ := baseField_derivatives_on (r := 1/10000) (by norm_num) le_rfl
  constructor
  · exact build_node_flow baseField_zero node_lip bd jac
  · apply build_node_flow (H := H) (by simp [baseField_zero])
    · exact node_lip.neg
    · intro x hx
      refine ⟨(bd x hx).1.neg,?_⟩
      simpa only [fderiv_neg,norm_neg] using (bd x hx).2
    · have e : fderiv ℝ (fun x => -baseField x) = -fderiv ℝ baseField := by
        funext x
        exact fderiv_neg
      rw [e]
      exact jac.neg

private theorem reflected_time {t : ℝ} (ht : t ∈ unitSegment) : 1-t ∈ unitSegment :=
  ⟨by linarith only [ht.2],by linarith only [ht.1]⟩

theorem reflect_unit_solution {F : ℝ → ProfilePoint → ProfilePoint} {u : ℝ → ProfilePoint}
    (h : solvesOn F u 0 1) :
    solvesOn (fun t v => -F (1-t) v) (fun t => u (1-t)) 0 1 := by
  intro t ht
  have d := (h _ (reflected_time ht)).scomp t ((hasDerivAt_id t).const_sub 1).hasDerivWithinAt
    (fun _ hs => reflected_time hs)
  simpa only [Function.comp_def,id_eq,neg_smul,one_smul] using d

private theorem terminal_bound {u du : ℝ → ProfilePoint}
    (h : ∀ t ∈ unitSegment, HasDerivWithinAt u (du t) unitSegment t)
    (bound : ∀ t ∈ unitSegment, ‖du t‖ ≤ 17*‖u t‖) {t : ℝ} (ht : t ∈ unitSegment) :
    ‖u t‖ ≤ 30000000*‖u 1‖ := by
  have d := reflect_unit_solution (F := fun s _ => du s) h
  have b s (hs : s ∈ unitSegment) : ‖-du (1-s)‖ ≤ 17*‖u (1-s)‖+0 := by
    simpa only [norm_neg,add_zero] using bound _ (reflected_time hs)
  have e := unit_defect (K := 17) (ε := 0) (by norm_num) le_rfl d b (reflected_time ht)
  simpa using e.trans (mul_le_mul_of_nonneg_right exp17_bound (by positivity))

private theorem node_compare {F : ProfilePoint → ProfilePoint} {u v : ℝ → ProfilePoint}
    (lip : LipschitzOnWith 17 F (closedBall 0 nodeFlowRadius))
    (hu : solvesOn (fun _ => F) u 0 1) (hv : solvesOn (fun _ => F) v 0 1)
    (um : ∀ t ∈ unitSegment, u t ∈ closedBall 0 nodeFlowRadius)
    (vm : ∀ t ∈ unitSegment, v t ∈ closedBall 0 nodeFlowRadius)
    {t : ℝ} (ht : t ∈ unitSegment) : ‖u t-v t‖ ≤ 30000000*‖u 1-v 1‖ := by
  apply terminal_bound (fun s hs => (hu s hs).sub (hv s hs)) _ ht
  intro s hs
  simpa [dist_eq_norm] using lip.dist_le_mul _ (um s hs) _ (vm s hs)

private theorem flow_inside {U : NodeEvolution} {F : ProfilePoint → ProfilePoint}
    (flow : NodeFlow F U) {x : ProfilePoint} (hx : ‖x‖ ≤ 2/10^13) {t : ℝ}
    (ht : t ∈ unitSegment) : U t x ∈ closedBall 0 nodeFlowRadius :=
  mem_closedBall_zero_iff.mpr ((flow.growth x hx t ht).trans
    ((mul_le_mul_of_nonneg_left hx (by norm_num : (0:ℝ) ≤ 30000000)).trans (by norm_num [nodeFlowRadius])))

theorem node_flow_derivative {F : ProfilePoint → ProfilePoint} {U : NodeEvolution}
    (flow : NodeFlow F U) {x : ProfilePoint} (hx : ‖x‖ ≤ 2/10^13) {t : ℝ}
    (ht : t ∈ unitSegment) : HasFDerivAt (U t) (fderiv ℝ (U t) x) x := by
  obtain ⟨_,_,d,_⟩ := flow.variation x hx
  exact (d t ht).1.differentiableAt.hasFDerivAt

theorem node_back_separation {B : NodeEvolution} (back : NodeFlow (fun x => -baseField x) B)
    {x y : ProfilePoint} (hx : ‖x‖ ≤ 2/10^13) (hy : ‖y‖ ≤ 2/10^13) :
    ‖x-y‖ ≤ 30000000*‖B 1 x-B 1 y‖ := by
  have z : (0:ℝ) ∈ unitSegment := ⟨le_rfl,zero_le_one⟩
  simpa only [back.initial] using node_compare node_lip.neg (back.trajectory x hx)
    (back.trajectory y hy) (fun _ ht => flow_inside back hx ht)
    (fun _ ht => flow_inside back hy ht) z

theorem node_back_jacobian_lower {B : NodeEvolution} (back : NodeFlow (fun x => -baseField x) B)
    {x : ProfilePoint} (hx : ‖x‖ ≤ 2/10^13) (h : ProfilePoint) :
    ‖h‖ ≤ 30000000*‖fderiv ℝ (B 1) x h‖ := by
  obtain ⟨V,v0,d,eqn⟩ := back.variation x hx
  have z : (0:ℝ) ∈ unitSegment := ⟨le_rfl,zero_le_one⟩
  have one : (1:ℝ) ∈ unitSegment := ⟨zero_le_one,le_rfl⟩
  have bd := (baseField_derivatives_on (r := 1/10000) (by norm_num) le_rfl).1
  have est := terminal_bound (eqn h) (fun t ht =>
    ((fderiv ℝ (fun x => -baseField x) (B t x)).le_opNorm (V t h)).trans
      (mul_le_mul_of_nonneg_right (show ‖fderiv ℝ (fun x => -baseField x) (B t x)‖ ≤ 17 by
        simpa only [fderiv_neg,norm_neg] using (bd _ (flow_inside back hx ht)).2) (norm_nonneg _))) z
  simpa only [v0,ContinuousLinearMap.id_apply,(d 1 one).1.fderiv] using est

theorem node_round_trip {U B : NodeEvolution} (forward : NodeFlow baseField U)
    (back : NodeFlow (fun x => -baseField x) B) {x : ProfilePoint} (hx : ‖x‖ ≤ 3/10^21) :
    U 1 x ∈ ball nodeCenter nodeWidth ∧ ∀ t ∈ unitSegment, U t x = B (1-t) (U 1 x) := by
  have one : (1:ℝ) ∈ unitSegment := ⟨zero_le_one,le_rfl⟩
  have small : ‖x‖ ≤ 2/10^13 := hx.trans (by norm_num)
  have inner := node_inner ((forward.growth x small 1 one).trans
    ((mul_le_mul_of_nonneg_left hx (by norm_num : (0:ℝ) ≤ 30000000)).trans (by norm_num)))
  have fit := node_outer (ball_subset_closedBall inner)
  have rev : solvesOn (fun _ => baseField) (fun t => B (1-t) (U 1 x)) 0 1 := by
    simpa only [neg_neg] using reflect_unit_solution (back.trajectory _ fit)
  refine ⟨inner,?_⟩
  intro t ht
  have e := node_compare node_lip (forward.trajectory x small) rev
    (fun _ hs => flow_inside forward small hs) (fun _ hs => flow_inside back fit (reflected_time hs)) ht
  simpa only [sub_self,back.initial,norm_zero,mul_zero,norm_le_zero_iff,sub_eq_zero] using e

end HopfSpec
