import HopfSpec.FastMode
import HopfSpec.ReverseGrowth

noncomputable section
open Set Metric
open scoped NNReal Topology Interval
namespace HopfSpec

/-- Two estimates on the same left-tail witness used to construct the matched nodes. -/
def UpstreamControl (d : FirstJoinData) : Prop :=
  ∀ p ∈ closedBall blockCenter blockWidth,
    ‖d.tail 0 p-linearTail d.modes 0 p‖ ≤ 13/10^36 ∧
    ∀ t ∈ unitSegment, ‖d.left t p-burntPoint‖ ≤ 3/10^21

theorem base_upstream_data : ∃ d, UpstreamControl d := by
  obtain ⟨b,X,u,g,cert⟩ := base_first_forward_block_with_cutoff
  obtain ⟨⟨U,advance⟩,⟨B,retreat⟩⟩ := signed_node_flows
  let d : FirstJoinData := {
    modes := b, tail := X, left := u, forward := U, back := B, graph := g
    start := fun p hp => (cert p hp).2.1
    leftODE := fun p hp => (cert p hp).2.2.1
    endpoint := by
      intro p hp
      have e := (cert p hp).2.2.2.2 1 (show (1:ℝ) ∈ unitSegment from ⟨zero_le_one,le_rfl⟩)
      exact ⟨e.1,e.2.1,e.2.2.2.1,e.2.2.2.2.1,by simpa only [mul_one] using e.2.2.2.2.2⟩
    advance := advance, retreat := retreat }
  exact ⟨d,fun p hp => ⟨(cert p hp).1,fun s hs => ((cert p hp).2.2.2.2 s hs).2.1⟩⟩

private theorem ou : (1:ℝ) ∈ unitSegment := ⟨zero_le_one,le_rfl⟩

private theorem left_shift_ode (d : FirstJoinData) {p : CutoffPoint} (hp : p ∈ closedBall blockCenter blockWidth) :
    solvesOn (fun _ => baseField) (fun s => d.left s p-burntPoint) 0 1 := by
  intro s hs
  have z := (d.leftODE p hp s hs).sub_const burntPoint
  simpa only [baseField,add_sub_cancel] using z

theorem upstream_predictor_error (d : FirstJoinData) (cert : UpstreamControl d) {p : CutoffPoint}
    (hp : p ∈ closedBall blockCenter blockWidth) :
    ‖(d.left 1 p-burntPoint)-modalPredictor d.modes p 1‖ ≤ 3/10^27 := by
  let b := d.modes
  let y s := d.left s p-burntPoint
  let v := modalPredictor b p
  let z s := Real.exp (2*s) • (y s-v s)
  let dz s := Real.exp (2*s) • ((baseField (y s)-baseMatrix (v s))+(2:ℝ) • (y s-v s))
  have ode := left_shift_ode d hp
  have hd s (hs : s ∈ unitSegment) : HasDerivWithinAt z (dz s) unitSegment s := by
    have a := (ode s hs).sub (modal_predictor_ode d.graph.1 p s).hasDerivWithinAt
    have h := (((hasDerivAt_id s).const_mul 2).exp.hasDerivWithinAt).smul a
    convert h using 1
    simp only [dz,y,v,b,id_eq,mul_one,smul_add,smul_smul]
  have bd s (hs : s ∈ unitSegment) : ‖dz s‖ ≤ (33/2)*‖z s‖+1/10^36 := by
    have ys := (cert p hp).2 s hs
    have rem := (field_quadratic_at ys (by norm_num)).trans
      (mul_le_mul_of_nonneg_left ys (by norm_num : (0:ℝ) ≤ 3100*(3/10^21)))
    have expbd : Real.exp (2*s) ≤ 8 := (Real.exp_le_exp.mpr (by linarith only [hs.2] : 2*s ≤ 2)).trans
      (expCheck_sound (I := NonemptyInterval.pure 2) (J := ⟨(0,8),by decide⟩) (m := 4) (n := 8)
        (by decide +kernel) (x := (2:ℝ)) ⟨by norm_num,by norm_num⟩).2
    have eqn : (baseField (y s)-baseMatrix (v s))+(2:ℝ) • (y s-v s) =
        (baseMatrix (y s-v s)+(2:ℝ) • (y s-v s))+(baseField (y s)-baseMatrix (y s)) := by
      rw [map_sub]; abel
    simp only [dz,z,norm_smul,Real.norm_eq_abs,abs_of_pos (Real.exp_pos _),eqn]
    have lin := (norm_add_le _ _).trans (add_le_add (shifted_matrix_bound (y s-v s)) rem)
    have step := mul_le_mul_of_nonneg_left lin (Real.exp_pos (2*s)).le
    rw [mul_add] at step
    have small := mul_le_mul_of_nonneg_right expbd (by norm_num : (0:ℝ) ≤ 3100*(3/10^21)*(3/10^21))
    calc _ ≤ _ := step
         _ ≤ _ := by nlinarith only [small,mul_nonneg (Real.exp_pos (2*s)).le (norm_nonneg (y s-v s))]
  have bdchart := (burnt_chart_constants (burnt_block_bounds
    (show leftParam ∈ Icc leftParam rightParam from ⟨le_rfl,by norm_num [leftParam,rightParam]⟩) d.graph.1)).2.2.1
  have start : ‖z 0‖ ≤ 13/10^34 := by
    simp only [z,y,v,b,mul_zero,Real.exp_zero,one_smul,d.start p hp,add_sub_cancel_left,modal_predictor_initial,←map_sub]
    exact ((d.modes.chart burntScale_pos.ne').toContinuousLinearMap.le_opNorm _).trans
      ((mul_le_mul bdchart (cert p hp).1 (norm_nonneg _) (by norm_num)).trans (by norm_num))
  have est := unit_defect (z := z) (K := 33/2) (by norm_num) (by norm_num) hd bd ou
  have e : Real.exp (29/2) ≤ 2000000 := by simpa only [mul_one] using arc_gain ou
  have split : Real.exp (33/2)=Real.exp 2*Real.exp (29/2) := by rw [←Real.exp_add]; norm_num
  simp only [z,mul_one,norm_smul,Real.norm_eq_abs,abs_of_pos (Real.exp_pos _),split,mul_assoc] at est
  have h := le_of_mul_le_mul_left est (Real.exp_pos 2)
  simp only [z,norm_smul,Real.norm_eq_abs,abs_of_pos (Real.exp_pos _)] at start
  have a := add_le_add_right start (1/10^36:ℝ)
  have nn : 0 ≤ Real.exp (2*0)*‖y 0-v 0‖+1/10^36 := by positivity
  exact h.trans ((mul_le_mul e a nn (by norm_num)).trans (by norm_num))

theorem upstream_residual_bound (d : FirstJoinData) (cert : UpstreamControl d) {p : CutoffPoint}
    (hp : p ∈ closedBall blockCenter blockWidth) :
    ‖d.left 1 p-burntPoint‖ ≤ 5/10^27 ∧ ‖firstJoinResidual d (p,nodeCenter)‖ ≤ 13/10^27 := by
  have tri := norm_add_le ((d.left 1 p-burntPoint)-modalPredictor d.modes p 1) (modalPredictor d.modes p 1)
  rw [sub_add_cancel] at tri
  have left := tri.trans ((add_le_add (upstream_predictor_error d cert hp) (modal_predictor_bound d.graph.1 hp ou)).trans
    (by norm_num : (3/10^27:ℝ)+2/10^27 ≤ 5/10^27))
  have back := (node_backward_growth d (node_center_size.trans (by norm_num)) ou).trans
    (mul_le_mul_of_nonneg_left node_center_size (by norm_num : (0:ℝ) ≤ 240000))
  exact ⟨left,(norm_sub_le _ _).trans ((add_le_add left back).trans (by norm_num))⟩

private theorem step_size (d : FirstJoinData) {x : ProfilePoint} (hx : ‖x‖ ≤ 2/10^13) {s : ℝ}
    (hs : s ∈ unitSegment) : ‖d.forward s x‖ ≤ 2000000*‖x‖ := by
  have zc := d.advance.growth 0 (by norm_num) s hs
  have eqn : d.forward s 0=0 := by simpa using zc
  simpa only [eqn,sub_zero] using arc_forward_lip d hx (by norm_num : ‖(0:ProfilePoint)‖ ≤ 2/10^13) hs

theorem upstream_reentry (d : FirstJoinData) (cert : UpstreamControl d) {p : CutoffPoint}
    (hp : p ∈ closedBall blockCenter blockWidth) :
    (∀ t ∈ unitSegment, ‖d.forward t (d.left 1 p-burntPoint)‖ ≤ 1/10^20) ∧
    (∀ t ∈ unitSegment, ‖d.forward t (firstJoinRoot d p)‖ ≤ 2/10^14) ∧
    ‖outerNode d p‖ < 2/10^13 ∧
    ‖outerNode d p-arcRight‖ ≤ 21/10^15 := by
  have l := (upstream_residual_bound d cert hp).1
  have q s (hs : s ∈ unitSegment) := (step_size d (l.trans (by norm_num)) hs).trans
    ((mul_le_mul_of_nonneg_left l (by norm_num : (0:ℝ) ≤ 2000000)).trans (by norm_num : (2000000:ℝ)*(5/10^27) ≤ 1/10^20))
  have q1 : ‖firstJoinRoot d p‖ ≤ 1/10^20 := q 1 ou
  have r s (hs : s ∈ unitSegment) := (step_size d (q1.trans (by norm_num)) hs).trans
    ((mul_le_mul_of_nonneg_left q1 (by norm_num : (0:ℝ) ≤ 2000000)).trans (by norm_num : (2000000:ℝ)*(1/10^20) ≤ 2/10^14))
  exact ⟨q,r,(r 1 ou).trans_lt (by norm_num),(norm_sub_le _ _).trans ((add_le_add (r 1 ou) arc_chord_constants.1).trans (by norm_num))⟩

theorem upstream_continuation (d : FirstJoinData) (cert : UpstreamControl d) {p : CutoffPoint}
    (hp : p ∈ closedBall blockCenter blockWidth) :
    ∃ w, solvesOn (fun _ => profileField leftParam) w 0 4 ∧
      EqOn w (fun s => d.left s p) (Icc 0 1) ∧
      EqOn w (fun s => burntPoint+d.back (2-s) (firstJoinRoot d p)) (Icc 1 2) ∧
      EqOn w (fun s => burntPoint+d.forward (s-2) (firstJoinRoot d p)) (Icc 2 3) ∧
      EqOn w (fun s => burntPoint+d.forward (s-3) (outerNode d p)) (Icc 3 4) := by
  obtain ⟨w,ode,a,b,c⟩ := multi_join_gluing d hp
  let r := outerNode d p
  have join : burntPoint+d.forward (3-3) r=w 3 := by
    rw [c (show (3:ℝ) ∈ Icc 2 3 from ⟨by norm_num,le_rfl⟩)]
    norm_num [r,outerNode,d.advance.initial]
  have sm := (upstream_reentry d cert hp).2.2.1.le
  have right : solvesOn (fun _ => profileField leftParam) (fun s => burntPoint+d.forward (s-3) r) 3 4 := by
    have hm : MapsTo (fun s : ℝ => s-3) (Icc 3 4) unitSegment := by
      intro t ht; change 0 ≤ t-3 ∧ t-3 ≤ 1
      exact ⟨by linarith only [ht.1],by linarith only [ht.2]⟩
    intro s hs
    have dr := (d.advance.trajectory r sm _ (hm hs)).scomp s ((hasDerivAt_id s).sub_const 3).hasDerivWithinAt hm
    simpa only [Function.comp_def,id_eq,one_smul,baseField] using dr.const_add burntPoint
  obtain ⟨z,sol,zl,zr⟩ := joinExactSegments (by norm_num : (0:ℝ) ≤ 3) (by norm_num) ode right join
  refine ⟨z,sol,fun t ht => (zl (show t ∈ Icc 0 3 from ⟨ht.1,ht.2.trans (by norm_num)⟩)).trans (a ht),
    fun t ht => (zl (show t ∈ Icc 0 3 from ⟨zero_le_one.trans ht.1,ht.2.trans (by norm_num)⟩)).trans (b ht),
    fun t ht => (zl (show t ∈ Icc 0 3 from ⟨(by norm_num : (0:ℝ) ≤ 2).trans ht.1,ht.2⟩)).trans (c ht),zr⟩

/-- Nonlinear forcing of the exact fast projection over one unit of physical distance. -/
theorem fast_step_error {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) {y : ℝ → ProfilePoint}
    (ode : solvesOn (fun _ => baseField) y 0 1) {R : ℝ} (r : R ≤ 1/100)
    (tube : ∀ t ∈ unitSegment, ‖y t‖ ≤ R) :
    |fastPhysical b (y 1)-Real.exp b.gp*fastPhysical b (y 0)| ≤ 10^9*R^2 := by
  let P := fastPhysical b
  let ref t := Real.exp (b.gp*t)*P (y 0)
  let z t := P (y t)-ref t
  let dz t := P (baseField (y t))-b.gp*ref t
  have hd t (ht : t ∈ unitSegment) : HasDerivWithinAt z (dz t) unitSegment t := by
    have dr : HasDerivAt ref (b.gp*ref t) t := by
      convert (((hasDerivAt_id t).const_mul b.gp).exp.mul_const (P (y 0))) using 1
      simp only [ref,id_eq,mul_one]; ring
    exact (P.hasFDerivAt.comp_hasDerivWithinAt t (ode t ht)).sub dr.hasDerivWithinAt
  have r0 := (norm_nonneg _).trans (tube 1 ou)
  have bound t (ht : t ∈ unitSegment) : ‖dz t‖ ≤ b.gp*‖z t‖+108500*R^2 := by
    have eqn : dz t=b.gp*z t+P (baseField (y t)-baseMatrix (y t)) := by
      simp only [dz,z,P,map_sub,fast_physical_linear hm]; ring
    have rem := (field_quadratic_at (tube t ht) r).trans (mul_le_mul_of_nonneg_left (tube t ht)
      (mul_nonneg (by norm_num : (0:ℝ) ≤ 3100) r0))
    have er := (fast_physical_bound hm (baseField (y t)-baseMatrix (y t))).trans
      (mul_le_mul_of_nonneg_left rem (by norm_num : (0:ℝ) ≤ 35))
    rw [eqn,Real.norm_eq_abs,Real.norm_eq_abs]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul,abs_of_pos b.gp_pos]
    exact add_le_add_left (er.trans_eq (by ring)) _
  have gr := norm_le_gronwallBound_of_norm_deriv_right_le (fun s hs => (hd s hs).continuousWithinAt)
    (fun s hs => (hd s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
    (le_refl _) (fun s hs => bound s (Ico_subset_Icc_self hs)) 1 ou
  have z0 : z 0=0 := by simp [z,ref]
  simp only [sub_zero,gronwallBound_of_K_ne_0 b.gp_pos.ne',z0,norm_zero,zero_mul,zero_add,mul_one,z,ref,Real.norm_eq_abs] at gr
  have eg : Real.exp b.gp-1 ≤ 75000 := by linarith only [base_fast_gain hm]
  have divbd : 108500*R^2/b.gp ≤ 10850*R^2 := (div_le_iff₀ b.gp_pos).mpr (by
    nlinarith only [mul_le_mul_of_nonneg_left (base_mode_separation hm).1
      (mul_nonneg (by norm_num : (0:ℝ) ≤ 10850) (sq_nonneg R))])
  exact gr.trans ((mul_le_mul divbd eg (sub_nonneg.mpr (Real.one_le_exp b.gp_pos.le))
    (mul_nonneg (by norm_num) (sq_nonneg R))).trans (by nlinarith only [sq_nonneg R]))

/-- The actual matched roots carry the same fast input through three consecutive units,
up to the indicated nonlinear remainder at each section. -/
theorem actual_fast_nodes (d : FirstJoinData) (cert : UpstreamControl d) {p : CutoffPoint}
    (hp : p ∈ closedBall blockCenter blockWidth) :
    let b := d.modes
    let a := fastInput b p
    let G := Real.exp b.gp
    |fastPhysical b (d.left 0 p-burntPoint)-a| ≤ 5/10^42 ∧
    |fastPhysical b (d.left 1 p-burntPoint)-G*a| ≤ 1/10^32 ∧
    |fastPhysical b (firstJoinRoot d p)-G^2*a| ≤ 8/10^28 ∧
    |fastPhysical b (outerNode d p)-G^3*a| ≤ 5/10^19 := by
  let b := d.modes
  let G := Real.exp b.gp
  let P := fastPhysical b
  let a := fastInput b p
  let x := d.left 1 p-burntPoint
  let q := firstJoinRoot d p
  have eg : G ≤ 75000 := base_fast_gain d.graph.1
  have init : |P (d.left 0 p-burntPoint)-a| ≤ 5/10^42 := by
    rw [d.start p hp,add_sub_cancel_left]
    exact (fast_chart b _).symm ▸ fast_cutoff_error d.graph hp (cert p hp).1
  have step {u v pred : ℝ} : |u-G*pred| ≤ |u-G*v|+G*|v-pred| := by
    have eqn : u-G*pred=(u-G*v)+G*(v-pred) := by ring
    rw [eqn]; exact (abs_add_le _ _).trans_eq (by rw [abs_mul,abs_of_pos (Real.exp_pos _)])
  have first := fast_step_error d.graph.1 (left_shift_ode d hp)
    (by norm_num : (3/10^21:ℝ) ≤ 1/100) (cert p hp).2
  have one : |P x-G*a| ≤ 1/10^32 := (step (v := P (d.left 0 p-burntPoint))).trans
    ((add_le_add first (mul_le_mul eg init (abs_nonneg _) (by norm_num))).trans (by norm_num))
  have ctrl := upstream_reentry d cert hp
  have xs : ‖x‖ ≤ 2/10^13 := (upstream_residual_bound d cert hp).1.trans (by norm_num)
  have qs : ‖q‖ ≤ 2/10^13 := (ctrl.1 1 ou).trans (by norm_num)
  have second := fast_step_error d.graph.1 (d.advance.trajectory x xs) (by norm_num : (1/10^20:ℝ) ≤ 1/100) ctrl.1
  have third := fast_step_error d.graph.1 (d.advance.trajectory q qs) (by norm_num : (2/10^14:ℝ) ≤ 1/100) ctrl.2.1
  simp only [d.advance.initial] at second third
  have two : |P q-G^2*a| ≤ 8/10^28 := by
    rw [show G^2*a=G*(G*a) by ring]
    exact (step (v := P x)).trans ((add_le_add second
      (mul_le_mul eg one (abs_nonneg _) (by norm_num))).trans (by norm_num))
  refine ⟨init,one,two,?_⟩
  change |P (outerNode d p)-G^3*a| ≤ _
  rw [show G^3*a=G*(G^2*a) by ring]
  exact (step (v := P q)).trans ((add_le_add third
    (mul_le_mul eg two (abs_nonneg _) (by norm_num))).trans (by norm_num))

theorem continued_species (d : FirstJoinData) (cert : UpstreamControl d) {p : CutoffPoint}
    (hp : p ∈ closedBall blockCenter blockWidth) {t : ℝ} (ht : t ∈ unitSegment) :
    let w := burntPoint+d.forward t (outerNode d p)
    7/10^33 ≤ w 2 ∧ 6/10^36 ≤ Real.exp (2*(3+t))*w 3 := by
  let r := outerNode d p
  let w s := burntPoint+d.forward s r
  have pr := multi_join_species d hp ou
  change 7/10^33 ≤ (burntPoint+r) 2 ∧ 6/10^36 ≤ Real.exp (2*(2+1))*(burntPoint+r) 3 at pr
  have w0 : w 0=burntPoint+r := by simp [w,d.advance.initial]
  have small : ‖r‖ ≤ 2/10^14 := (upstream_reentry d cert hp).2.1 1 ou
  have ok : ‖r‖ ≤ 2/10^13 := small.trans (by norm_num)
  have ode : solvesOn (fun _ => profileField leftParam) w 0 1 :=
    fun s hs => (d.advance.trajectory r ok s hs).const_add burntPoint
  have tube s (hs : s ∈ unitSegment) : ‖w s-burntPoint‖ ≤ 1/100000 := by
    simpa only [w,add_sub_cancel_left] using (step_size d ok hs).trans
      ((mul_le_mul_of_nonneg_left small (by norm_num : (0:ℝ) ≤ 2000000)).trans (by norm_num : (2000000:ℝ)*(2/10^14) ≤ 1/100000))
  have j : 0 < (burntPoint+r) 3 := pos_of_mul_pos_right
    (lt_of_lt_of_le (by norm_num : (0:ℝ) < 6/10^36) pr.2) (Real.exp_pos _).le
  have sp := hot_block_species ode tube (w0.symm ▸ lt_of_lt_of_le (by norm_num) pr.1) (w0.symm ▸ j) ht
  rw [w0] at sp
  refine ⟨pr.1.trans sp.1,?_⟩
  rw [mul_add,Real.exp_add,mul_assoc]
  norm_num only at pr ⊢
  exact pr.2.trans (mul_le_mul_of_nonneg_left sp.2 (Real.exp_pos _).le)

/-- On one concrete family from the true burned tail, the whole original box
meets the next unit-flow domain and gives a profile through the fourth section. -/
theorem base_upstream_certificate :
    ∃ d : FirstJoinData, UpstreamControl d ∧ ∀ p ∈ closedBall blockCenter blockWidth,
      ‖firstJoinResidual d (p,nodeCenter)‖ ≤ 13/10^27 ∧
      ‖outerNode d p‖ ≤ 2/10^14 ∧ ‖outerNode d p‖ < 2/10^13 ∧
      ∃ w, solvesOn (fun _ => profileField leftParam) w 0 4 ∧
        w 0=burntPoint+(d.modes.chart burntScale_pos.ne') (d.tail 0 p) ∧
        w 4=burntPoint+d.forward 1 (outerNode d p) := by
  obtain ⟨d,cert⟩ := base_upstream_data
  refine ⟨d,cert,?_⟩
  intro p hp
  have v := upstream_reentry d cert hp
  obtain ⟨w,ode,a,_,_,e⟩ := upstream_continuation d cert hp
  refine ⟨(upstream_residual_bound d cert hp).2,v.2.1 1 ou,v.2.2.1,w,ode,
    (a (show (0:ℝ) ∈ Icc 0 1 from ⟨le_rfl,zero_le_one⟩)).trans (d.start p hp),?_⟩
  simpa only [show (4:ℝ)-3=1 by norm_num] using e (show (4:ℝ) ∈ Icc 3 4 from ⟨by norm_num,le_rfl⟩)

end HopfSpec
