import HopfSpec.ReversibleBlock
import HopfSpec.ODEMesh

noncomputable section
open Set Metric
open scoped NNReal Topology
namespace HopfSpec

/-- Independent shooting data on [-184,-183] and [-183,-182]. States
on the second interval are expressed relative to the burnt equilibrium. -/
structure FirstJoinData where
  modes : SaddleBlocks
  tail : ℝ → CutoffPoint → ProfilePoint
  left : ℝ → CutoffPoint → ProfilePoint
  forward : NodeEvolution
  back : NodeEvolution
  graph : ExactTailCoordinates leftParam modes tail
  start : ∀ p ∈ closedBall blockCenter blockWidth,
    left 0 p = burntPoint+(modes.chart burntScale_pos.ne') (tail 0 p)
  leftODE : ∀ p ∈ closedBall blockCenter blockWidth,
    solvesOn (fun _ => profileField leftParam) (fun t => left t p) 0 1
  endpoint : ∀ p ∈ closedBall blockCenter blockWidth,
    HasFDerivAt (left 1) (fderiv ℝ (left 1) p) p ∧ ‖left 1 p-burntPoint‖ ≤ 3/10^21 ∧
    ‖fderiv ℝ (left 1) p-firstBlockReference modes 1‖ ≤ 11 ∧
    7/10^33 ≤ left 1 p 2 ∧ 6/10^36 ≤ Real.exp 2 * left 1 p 3
  advance : NodeFlow baseField forward
  retreat : NodeFlow (fun x => -baseField x) back

theorem base_first_join_data : Nonempty FirstJoinData := by
  obtain ⟨b,X,u,g,cert⟩ := base_first_forward_block
  obtain ⟨⟨U,advance⟩,⟨B,retreat⟩⟩ := signed_node_flows
  refine ⟨⟨b,X,u,U,B,g,fun p hp => (cert p hp).1,fun p hp => (cert p hp).2.1,?_,advance,retreat⟩⟩
  intro p hp
  have e := (cert p hp).2.2.2 1 (show (1:ℝ) ∈ unitSegment from ⟨zero_le_one,le_rfl⟩)
  exact ⟨e.1,e.2.1,e.2.2.2.1,e.2.2.2.2.1,by simpa only [mul_one] using e.2.2.2.2.2⟩

def firstJoinResidual (d : FirstJoinData) (v : CutoffPoint × ProfilePoint) : ProfilePoint :=
  (d.left 1 v.1-burntPoint)-d.back 1 v.2

def firstJoinRoot (d : FirstJoinData) (p : CutoffPoint) : ProfilePoint :=
  d.forward 1 (d.left 1 p-burntPoint)

/-- Fréchet derivative with both independent shooting inputs free. -/
theorem first_join_derivative (d : FirstJoinData) {p : CutoffPoint} {q : ProfilePoint}
    (hp : p ∈ closedBall blockCenter blockWidth) (hq : q ∈ nodeBox) :
    HasFDerivAt (firstJoinResidual d)
      ((fderiv ℝ (d.left 1) p).comp (ContinuousLinearMap.fst ℝ CutoffPoint ProfilePoint) -
       (fderiv ℝ (d.back 1) q).comp (ContinuousLinearMap.snd ℝ CutoffPoint ProfilePoint)) (p,q) := by
  have dp := (d.endpoint p hp).1.comp (p,q) (ContinuousLinearMap.fst ℝ CutoffPoint ProfilePoint).hasFDerivAt
  have dq := (node_flow_derivative d.retreat (node_outer hq)
    (show (1:ℝ) ∈ unitSegment from ⟨zero_le_one,le_rfl⟩)).comp (p,q)
    (ContinuousLinearMap.snd ℝ CutoffPoint ProfilePoint).hasFDerivAt
  exact (dp.sub_const burntPoint).sub dq

theorem first_join_right_inverse (d : FirstJoinData) {q : ProfilePoint} (hq : q ∈ nodeBox) :
    ∃ e : ProfilePoint ≃L[ℝ] ProfilePoint,
      e.toContinuousLinearMap = -fderiv ℝ (d.back 1) q ∧ ‖e.symm.toContinuousLinearMap‖ ≤ 30000000 := by
  let A := -fderiv ℝ (d.back 1) q
  have lower (h : ProfilePoint) : ‖h‖ ≤ 30000000*‖A h‖ := by
    simpa only [A,ContinuousLinearMap.neg_apply,norm_neg] using node_back_jacobian_lower d.retreat (node_outer hq) h
  have inj : Function.Injective A := by
    intro u v eqn
    have hh := lower (u-v)
    rw [map_sub,eqn,sub_self,norm_zero,mul_zero,norm_le_zero_iff,sub_eq_zero] at hh
    exact hh
  have sur := LinearMap.surjective_of_injective (f := A.toLinearMap) inj
  let e := ContinuousLinearEquiv.ofBijective A (LinearMap.ker_eq_bot.mpr inj) (LinearMap.range_eq_top.mpr sur)
  refine ⟨e,rfl,ContinuousLinearMap.opNorm_le_bound _ (by norm_num) (fun h => ?_)⟩
  have eqn : A (e.symm h)=h := e.apply_symm_apply h
  simpa only [eqn,ContinuousLinearEquiv.coe_coe] using lower (e.symm h)

theorem first_join_root_spec (d : FirstJoinData) {p : CutoffPoint}
    (hp : p ∈ closedBall blockCenter blockWidth) :
    firstJoinRoot d p ∈ ball nodeCenter nodeWidth ∧ firstJoinResidual d (p,firstJoinRoot d p)=0 ∧
    ∀ q ∈ nodeBox, ‖q-firstJoinRoot d p‖ ≤ 30000000*‖firstJoinResidual d (p,q)‖ := by
  let x := d.left 1 p-burntPoint
  have rt := node_round_trip d.advance d.retreat (d.endpoint p hp).2.1
  have z := rt.2 0 (show (0:ℝ) ∈ unitSegment from ⟨le_rfl,zero_le_one⟩)
  have eqn : d.back 1 (firstJoinRoot d p)=x := by simpa only [sub_zero,d.advance.initial] using z.symm
  refine ⟨rt.1,sub_eq_zero.mpr eqn.symm,?_⟩
  intro q hq
  have bound := node_back_separation d.retreat (node_outer hq) (node_outer (ball_subset_closedBall rt.1))
  change ‖q-firstJoinRoot d p‖ ≤ 30000000*‖d.back 1 q-d.back 1 (firstJoinRoot d p)‖ at bound
  rw [eqn,norm_sub_rev (d.back 1 q) x] at bound
  exact bound

theorem first_join_unique (d : FirstJoinData) {p : CutoffPoint}
    (hp : p ∈ closedBall blockCenter blockWidth) :
    ∃! q, q ∈ nodeBox ∧ firstJoinResidual d (p,q)=0 := by
  obtain ⟨inner,root,est⟩ := first_join_root_spec d hp
  refine ⟨firstJoinRoot d p,⟨ball_subset_closedBall inner,root⟩,?_⟩
  intro q hq
  have bound := est q hq.1
  simpa only [hq.2,norm_zero,mul_zero,norm_le_zero_iff,sub_eq_zero] using bound

theorem first_join_root_derivative (d : FirstJoinData) {p : CutoffPoint}
    (hp : p ∈ closedBall blockCenter blockWidth) :
    HasFDerivAt (firstJoinRoot d)
      ((fderiv ℝ (d.forward 1) (d.left 1 p-burntPoint)).comp (fderiv ℝ (d.left 1) p)) p :=
  (node_flow_derivative d.advance ((d.endpoint p hp).2.1.trans (by norm_num))
    (show (1:ℝ) ∈ unitSegment from ⟨zero_le_one,le_rfl⟩)).comp p
    ((d.endpoint p hp).1.sub_const burntPoint)

theorem first_join_gluing (d : FirstJoinData) {p : CutoffPoint}
    (hp : p ∈ closedBall blockCenter blockWidth) :
    ∃ w, solvesOn (fun _ => profileField leftParam) w 0 2 ∧
      EqOn w (fun s => d.left s p) (Icc 0 1) ∧
      EqOn w (fun s => burntPoint+d.back (2-s) (firstJoinRoot d p)) (Icc 1 2) := by
  let q := firstJoinRoot d p
  obtain ⟨inner,root,_⟩ := first_join_root_spec d hp
  have eqn : (d.left 1 p-burntPoint)=d.back 1 q := sub_eq_zero.mp root
  have join : burntPoint+d.back (2-1) q = d.left 1 p := by
    norm_num only
    rw [←eqn]
    abel
  apply joinExactSegments zero_le_one (by norm_num) (d.leftODE p hp) _ join
  have ode := d.retreat.trajectory q (node_outer (ball_subset_closedBall inner))
  have hm : MapsTo (fun s : ℝ => 2-s) (Icc 1 2) unitSegment := by
    intro t ht
    change 0 ≤ 2-t ∧ 2-t ≤ 1
    exact ⟨by linarith only [ht.2],by linarith only [ht.1]⟩
  intro s hs
  have dr := (ode _ (hm hs)).scomp s ((hasDerivAt_id s).const_sub 2).hasDerivWithinAt hm
  simpa only [Function.comp_def,id_eq,neg_smul,one_smul,neg_neg,baseField] using dr.const_add burntPoint

/-- Species bounds on the matched right segment, with the same time origin
as the first segment. -/
theorem first_join_species (d : FirstJoinData) {p : CutoffPoint}
    (hp : p ∈ closedBall blockCenter blockWidth) {t : ℝ} (ht : t ∈ unitSegment) :
    let w := burntPoint+d.back (1-t) (firstJoinRoot d p)
    7/10^33 ≤ w 2 ∧ 6/10^36 ≤ Real.exp (2*(1+t))*w 3 := by
  let x := d.left 1 p-burntPoint
  let w (s : ℝ) := burntPoint+d.forward s x
  have entry := d.endpoint p hp
  have small : ‖x‖ ≤ 2/10^13 := entry.2.1.trans (by norm_num)
  have w0 : w 0 = d.left 1 p := by simp [w,d.advance.initial,x]
  have ode : solvesOn (fun _ => profileField leftParam) w 0 1 :=
    fun s hs => (d.advance.trajectory x small s hs).const_add burntPoint
  have tube s (hs : s ∈ unitSegment) : ‖w s-burntPoint‖ ≤ 1/100000 := by
    simpa only [w,add_sub_cancel_left] using (d.advance.growth x small s hs).trans
      ((mul_le_mul_of_nonneg_left entry.2.1 (by norm_num : (0:ℝ) ≤ 30000000)).trans (by norm_num : (30000000:ℝ)*(3/10^21) ≤ 1/100000))
  have j : 0 < d.left 1 p 3 := pos_of_mul_pos_right
    (lt_of_lt_of_le (by norm_num : (0:ℝ) < 6/10^36) entry.2.2.2.2) (Real.exp_pos _).le
  have sp := hot_block_species ode tube (w0.symm ▸ lt_of_lt_of_le (by norm_num) entry.2.2.2.1)
    (w0.symm ▸ j) ht
  rw [w0] at sp
  have agree : w t = burntPoint+d.back (1-t) (firstJoinRoot d p) :=
    congrArg (burntPoint+·) ((node_round_trip d.advance d.retreat entry.2.1).2 t ht)
  rw [←agree]
  refine ⟨entry.2.2.2.1.trans sp.1,?_⟩
  rw [mul_add,mul_one,Real.exp_add,mul_assoc]
  exact entry.2.2.2.2.trans (mul_le_mul_of_nonneg_left sp.2 (Real.exp_pos _).le)

/-- Matching differentiates on the entire original parameter box, including its faces. -/
theorem first_join_tangent (d : FirstJoinData) {p : CutoffPoint}
    (hp : p ∈ closedBall blockCenter blockWidth) :
    (fderiv ℝ (d.back 1) (firstJoinRoot d p)).comp (fderiv ℝ (firstJoinRoot d) p) =
      fderiv ℝ (d.left 1) p := by
  have inner := (first_join_root_spec d hp).1
  have dr := (node_flow_derivative d.retreat (node_outer (ball_subset_closedBall inner))
    (show (1:ℝ) ∈ unitSegment from ⟨zero_le_one,le_rfl⟩)).comp p
    (first_join_root_derivative d hp).differentiableAt.hasFDerivAt
  have ne : (interior (closedBall blockCenter blockWidth)).Nonempty := by
    rw [interior_closedBall _ (by norm_num [blockWidth])]
    exact ⟨blockCenter,mem_ball_self (by norm_num [blockWidth])⟩
  have ud := uniqueDiffOn_convex (convex_closedBall blockCenter blockWidth) ne p hp
  apply ud.eq _ ((d.endpoint p hp).1.sub_const burntPoint).hasFDerivWithinAt
  exact dr.hasFDerivWithinAt.congr (fun r hr => sub_eq_zero.mp (first_join_root_spec d hr).2.1)
    (sub_eq_zero.mp (first_join_root_spec d hp).2.1)

end HopfSpec
