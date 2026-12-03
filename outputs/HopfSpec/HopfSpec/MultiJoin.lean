import HopfSpec.NodePropagation
import HopfSpec.CandidateArc

noncomputable section
open Set Metric
open scoped Topology NNReal
namespace HopfSpec

abbrev NodePair := ProfilePoint × ProfilePoint
def outerNodeBox := closedBall arcRight (2/10^8)
def multiResidual (d : FirstJoinData) (p : CutoffPoint) (v : NodePair) : NodePair :=
  (firstJoinResidual d (p,v.1), v.2-d.forward 1 v.1)
def outerNode (d : FirstJoinData) (p : CutoffPoint) := d.forward 1 (firstJoinRoot d p)

private theorem one_unit : (1:ℝ) ∈ unitSegment := ⟨zero_le_one,le_rfl⟩

private theorem forward_size (d : FirstJoinData) {q : ProfilePoint} (hq : ‖q‖ ≤ 2/10^13)
    {t : ℝ} (ht : t ∈ unitSegment) : ‖d.forward t q‖ ≤ 2000000*‖q‖ := by
  have zero t (ht : t ∈ unitSegment) : d.forward t 0=0 := by
    have z := d.advance.growth 0 (by norm_num) t ht
    simpa using z
  simpa only [zero t ht,sub_zero] using arc_forward_lip d hq (by norm_num : ‖(0:ProfilePoint)‖ ≤ 2/10^13) ht

theorem matched_nodes_size (d : FirstJoinData) {p : CutoffPoint} (hp : p ∈ closedBall blockCenter blockWidth) :
    ‖firstJoinRoot d p‖ ≤ 6/10^15 ∧
      ∀ t ∈ unitSegment, ‖d.forward t (firstJoinRoot d p)‖ ≤ 12/10^9 := by
  have entry := (d.endpoint p hp).2.1
  have q : ‖firstJoinRoot d p‖ ≤ 6/10^15 := (forward_size d (entry.trans (by norm_num)) one_unit).trans
    ((mul_le_mul_of_nonneg_left entry (by norm_num : (0:ℝ) ≤ 2000000)).trans (by norm_num))
  exact ⟨q,fun _ ht => (forward_size d (q.trans (by norm_num)) ht).trans
    ((mul_le_mul_of_nonneg_left q (by norm_num : (0:ℝ) ≤ 2000000)).trans (by norm_num))⟩

theorem multi_join_eliminate (d : FirstJoinData) {p : CutoffPoint}
    (hp : p ∈ closedBall blockCenter blockWidth) {v : NodePair} (hq : v.1 ∈ nodeBox) :
    multiResidual d p v=0 ↔ v=(firstJoinRoot d p,outerNode d p) := by
  constructor
  · intro h
    have first : firstJoinResidual d (p,v.1)=0 := congrArg Prod.fst h
    have second : v.2-d.forward 1 v.1=0 := congrArg Prod.snd h
    have q : v.1=firstJoinRoot d p := by
      have est := (first_join_root_spec d hp).2.2 v.1 hq
      simpa only [first,norm_zero,mul_zero,norm_le_zero_iff,sub_eq_zero] using est
    exact Prod.ext q ((sub_eq_zero.mp second).trans (congrArg (d.forward 1) q))
  · rintro rfl
    exact Prod.ext (first_join_root_spec d hp).2.1 (sub_self _)

theorem multi_join_unique (d : FirstJoinData) {p : CutoffPoint} (hp : p ∈ closedBall blockCenter blockWidth) :
    ∃! v : NodePair, v.1 ∈ nodeBox ∧ v.2 ∈ outerNodeBox ∧ multiResidual d p v=0 := by
  have q := ball_subset_closedBall (first_join_root_spec d hp).1
  have r : outerNode d p ∈ outerNodeBox := by
    apply mem_closedBall.mpr
    rw [dist_eq_norm]
    exact (norm_sub_le _ _).trans ((add_le_add ((matched_nodes_size d hp).2 1 one_unit)
      arc_chord_constants.1).trans (by norm_num))
  let v : NodePair := (firstJoinRoot d p,outerNode d p)
  exact ⟨v,⟨q,r,(multi_join_eliminate d hp (v := v) q).mpr rfl⟩,
    fun w hw => (multi_join_eliminate d hp hw.1).mp hw.2.2⟩

/-- A posteriori estimates for both nodes of the joint residual. -/
theorem multi_join_error (d : FirstJoinData) {p : CutoffPoint} (hp : p ∈ closedBall blockCenter blockWidth)
    (v : NodePair) (hq : v.1 ∈ nodeBox) :
    ‖v.1-firstJoinRoot d p‖ ≤ 2000000*‖(multiResidual d p v).1‖ ∧
    ‖v.2-outerNode d p‖ ≤ ‖(multiResidual d p v).2‖+4000000000000*‖(multiResidual d p v).1‖ := by
  have root := first_join_root_spec d hp
  have qmem := node_outer (ball_subset_closedBall root.1)
  have matchEq : d.left 1 p-burntPoint=d.back 1 (firstJoinRoot d p) := sub_eq_zero.mp root.2.1
  have q : ‖v.1-firstJoinRoot d p‖ ≤ 2000000*‖(multiResidual d p v).1‖ := by
    change _ ≤ 2000000*‖(d.left 1 p-burntPoint)-d.back 1 v.1‖
    rw [matchEq,norm_sub_rev (d.back 1 (firstJoinRoot d p))]
    exact arc_backward_separation d (node_outer hq) qmem
  refine ⟨q,?_⟩
  have tri := norm_add_le (v.2-d.forward 1 v.1) (d.forward 1 v.1-outerNode d p)
  rw [sub_add_sub_cancel] at tri
  have f := (arc_forward_lip d (node_outer hq) qmem one_unit).trans
    (mul_le_mul_of_nonneg_left q (by norm_num : (0:ℝ) ≤ 2000000))
  rw [←mul_assoc,show (2000000:ℝ)*2000000=4000000000000 by norm_num] at f
  exact tri.trans (add_le_add_left f _)

theorem multi_join_tangent (d : FirstJoinData) {p : CutoffPoint} (hp : p ∈ closedBall blockCenter blockWidth) :
    HasFDerivAt (outerNode d) ((fderiv ℝ (d.forward 1) (firstJoinRoot d p)).comp
        (fderiv ℝ (firstJoinRoot d) p)) p ∧
    ∀ h : CutoffPoint, ∃! v : NodePair,
      fderiv ℝ (d.back 1) (firstJoinRoot d p) v.1 = fderiv ℝ (d.left 1) p h ∧
      v.2 = fderiv ℝ (d.forward 1) (firstJoinRoot d p) v.1 := by
  have qm := ball_subset_closedBall (first_join_root_spec d hp).1
  have dq := (first_join_root_derivative d hp).differentiableAt.hasFDerivAt
  have dr := (node_flow_derivative d.advance (node_outer qm) one_unit).comp p dq
  refine ⟨dr,?_⟩
  intro h
  let a := fderiv ℝ (firstJoinRoot d) p h
  have matched : fderiv ℝ (d.back 1) (firstJoinRoot d p) a = fderiv ℝ (d.left 1) p h :=
    DFunLike.congr_fun (first_join_tangent d hp) h
  obtain ⟨e,he,_⟩ := first_join_right_inverse d qm
  refine ⟨(a,fderiv ℝ (d.forward 1) (firstJoinRoot d p) a),⟨matched,rfl⟩,?_⟩
  intro v hv
  have hq : v.1=a := by
    apply e.injective
    change e.toContinuousLinearMap v.1=e.toContinuousLinearMap a
    rw [he,ContinuousLinearMap.neg_apply,ContinuousLinearMap.neg_apply,hv.1,matched]
  exact Prod.ext hq (hv.2.trans (congrArg _ hq))

private theorem chord_bound {s : ℝ} (hs : s ∈ unitSegment) : ‖arcChord s‖ ≤ 5/10^32 := by
  have t : ‖s‖ ≤ 1 := by simpa only [Real.norm_eq_abs,abs_of_nonneg hs.1] using hs.2
  exact (norm_add_le _ _).trans ((add_le_add node_center_size ((norm_smul s (arcRight-nodeCenter)).le.trans
    (mul_le_mul t arc_chord_constants.2 (norm_nonneg _) zero_le_one))).trans (by norm_num))

private theorem center_propagation (d : FirstJoinData) {t : ℝ} (ht : t ∈ unitSegment) :
    ‖d.forward t nodeCenter-arcChord t‖ ≤ 16/10^25 := by
  have c := node_center_size.trans (by norm_num : (3/10^32:ℝ) ≤ 2/10^13)
  let u s := d.forward s nodeCenter
  let z s := u s-arcChord s
  let dz s := baseField (u s)-(arcRight-nodeCenter)
  have hd s (hs : s ∈ unitSegment) : HasDerivWithinAt z (dz s) unitSegment s :=
    (d.advance.trajectory nodeCenter c s hs).sub
      (by simpa only [one_smul,id_eq] using
        (((hasDerivAt_id s).smul_const (arcRight-nodeCenter)).const_add nodeCenter).hasDerivWithinAt)
  have lip := baseField_lip_on (r := nodeFlowRadius) (by norm_num [nodeFlowRadius]) (by norm_num [nodeFlowRadius])
  have cm s (hs : s ∈ unitSegment) : arcChord s ∈ closedBall 0 nodeFlowRadius :=
    mem_closedBall_zero_iff.mpr ((chord_bound hs).trans (by norm_num [nodeFlowRadius]))
  have estimate s (hs : s ∈ unitSegment) : ‖dz s‖ ≤ 17*‖z s‖ + 9/10^31 := by
    have l := lip.dist_le_mul _ (small_node_path d.advance c hs) _ (cm s hs)
    have v := lip.dist_le_mul _ (cm s hs) 0 (mem_closedBall_self (by norm_num [nodeFlowRadius]))
    rw [baseField_zero,dist_zero_right,dist_zero_right] at v
    simp only [dist_eq_norm] at l
    have f := (norm_sub_le (baseField (arcChord s)) (arcRight-nodeCenter)).trans (add_le_add
      (v.trans (mul_le_mul_of_nonneg_left (chord_bound hs) (by norm_num))) arc_chord_constants.2)
    have tri := norm_add_le (baseField (u s)-baseField (arcChord s)) (baseField (arcChord s)-(arcRight-nodeCenter))
    rw [sub_add_sub_cancel] at tri
    exact tri.trans (add_le_add l (f.trans (by norm_num)))
  have zero : z 0=0 := by simp [z,u,arcChord,d.advance.initial]
  have e := norm_le_gronwallBound_of_norm_deriv_right_le (fun s hs => (hd s hs).continuousWithinAt)
    (fun s hs => (hd s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
    (le_refl _) (fun s hs => estimate s (Ico_subset_Icc_self hs)) t ht
  simp only [sub_zero,gronwallBound_of_K_ne_0 (by norm_num : (17:ℝ) ≠ 0),zero,norm_zero,zero_mul,zero_add] at e
  have expbd := (Real.exp_le_exp.mpr (by linarith only [ht.2] : 17*t ≤ 17)).trans exp17_bound
  exact e.trans (by linarith only [expbd])

theorem multi_join_candidate_error (d : FirstJoinData) {q : ProfilePoint} (hq : q ∈ nodeBox)
    {t : ℝ} (ht : t ∈ unitSegment) {k : ArcCubic} (hk : k ∈ archivedArc)
    (hcell : arcParameter t ∈ Icc (k.lo:ℝ) k.hi) :
    ‖d.forward t q-arcValue k t‖ ≤ 2000000*‖q-nodeCenter‖+2/10^24 := by
  have f := arc_forward_lip d (node_outer hq) (node_center_size.trans (by norm_num)) ht
  have c := center_propagation d ht
  have a := archived_arc_chord_error hk hcell
  rw [norm_sub_rev (arcValue k t)] at a
  have tri (x y z : ProfilePoint) : ‖x-z‖ ≤ ‖x-y‖+‖y-z‖ := by
    simpa only [sub_add_sub_cancel] using norm_add_le (x-y) (y-z)
  exact (tri _ (d.forward t nodeCenter) _).trans ((add_le_add f ((tri _ (arcChord t) _).trans
    (add_le_add c a))).trans (by linarith))

theorem multi_join_gluing (d : FirstJoinData) {p : CutoffPoint} (hp : p ∈ closedBall blockCenter blockWidth) :
    ∃ w, solvesOn (fun _ => profileField leftParam) w 0 3 ∧
      EqOn w (fun s => d.left s p) (Icc 0 1) ∧
      EqOn w (fun s => burntPoint+d.back (2-s) (firstJoinRoot d p)) (Icc 1 2) ∧
      EqOn w (fun s => burntPoint+d.forward (s-2) (firstJoinRoot d p)) (Icc 2 3) := by
  obtain ⟨w,ode,wl,wr⟩ := first_join_gluing d hp
  let q := firstJoinRoot d p
  have join : burntPoint+d.forward (2-2) q = w 2 := by
    rw [wr (show (2:ℝ) ∈ Icc 1 2 from ⟨by norm_num,le_rfl⟩)]
    simp [q,d.advance.initial,d.retreat.initial]
  have qm := node_outer (ball_subset_closedBall (first_join_root_spec d hp).1)
  have right : solvesOn (fun _ => profileField leftParam) (fun s => burntPoint+d.forward (s-2) q) 2 3 := by
    have hm : MapsTo (fun s : ℝ => s-2) (Icc 2 3) unitSegment := by
      intro t ht
      change 0 ≤ t-2 ∧ t-2 ≤ 1
      exact ⟨by linarith only [ht.1],by linarith only [ht.2]⟩
    intro s hs
    have dr := (d.advance.trajectory q qm _ (hm hs)).scomp s ((hasDerivAt_id s).sub_const 2).hasDerivWithinAt hm
    simpa only [Function.comp_def,id_eq,one_smul,baseField] using dr.const_add burntPoint
  obtain ⟨z,sol,zl,zr⟩ := joinExactSegments (by norm_num : (0:ℝ) ≤ 2) (by norm_num) ode right join
  refine ⟨z,sol,fun t ht => (zl (show t ∈ Icc 0 2 from ⟨ht.1,ht.2.trans (by norm_num)⟩)).trans (wl ht),
    fun t ht => (zl (show t ∈ Icc 0 2 from ⟨zero_le_one.trans ht.1,ht.2⟩)).trans (wr ht),zr⟩

/-- The derivative in the two independent four-dimensional node variables. -/
theorem multi_join_jacobian (d : FirstJoinData) (p : CutoffPoint) (v : NodePair) (hq : v.1 ∈ nodeBox) :
    let P := ContinuousLinearMap.fst ℝ ProfilePoint ProfilePoint
    let S := ContinuousLinearMap.snd ℝ ProfilePoint ProfilePoint
    HasFDerivAt (multiResidual d p)
      ((-((fderiv ℝ (d.back 1) v.1).comp P)).prod
        (S-(fderiv ℝ (d.forward 1) v.1).comp P)) v := by
  dsimp only
  let P := ContinuousLinearMap.fst ℝ ProfilePoint ProfilePoint
  let S := ContinuousLinearMap.snd ℝ ProfilePoint ProfilePoint
  have b := (node_flow_derivative d.retreat (node_outer hq) one_unit).comp v P.hasFDerivAt
  have f := (node_flow_derivative d.advance (node_outer hq) one_unit).comp v P.hasFDerivAt
  exact (b.const_sub (d.left 1 p-burntPoint)).prodMk (S.hasFDerivAt.sub f)

private theorem node_interior {q : ProfilePoint} (hq : q ∈ nodeBox) : q ∈ ball 0 (2/10^13) := by
  have dist := mem_closedBall.mp hq
  rw [dist_eq_norm] at dist
  have tri := norm_add_le (q-nodeCenter) nodeCenter
  rw [sub_add_cancel] at tri
  exact mem_ball_zero_iff.mpr (tri.trans_lt ((add_le_add dist node_center_size).trans_lt (by norm_num [nodeWidth])))

private theorem forward_jac_norm (d : FirstJoinData) {q : ProfilePoint} (hq : q ∈ nodeBox) :
    ‖fderiv ℝ (d.forward 1) q‖ ≤ 2000000 := by
  have lip : LipschitzOnWith 2000000 (d.forward 1) (closedBall 0 (2/10^13)) := by
    apply LipschitzOnWith.of_dist_le_mul
    intro x hx y hy
    simpa [dist_eq_norm] using arc_forward_lip d (mem_closedBall_zero_iff.mp hx) (mem_closedBall_zero_iff.mp hy) one_unit
  exact norm_fderiv_le_of_lipschitzOn ℝ (closedBall_mem_nhds_of_mem (node_interior hq)) lip

private theorem back_jac_lower (d : FirstJoinData) {q : ProfilePoint} (hq : q ∈ nodeBox) (h : ProfilePoint) :
    ‖h‖ ≤ 2000000*‖fderiv ℝ (d.back 1) q h‖ := by
  let line (s : ℝ) := q+s • h
  have dz : HasDerivAt line h 0 := by
    simpa only [id_eq,one_smul] using ((hasDerivAt_id (0:ℝ)).smul_const h).const_add q
  have init : line 0=q := by simp [line]
  have b := (node_flow_derivative d.retreat (node_outer hq) one_unit).comp_hasDerivAt_of_eq 0 dz init.symm
  have lim := b.tendsto_slope_zero_right.norm
  have small : ∀ᶠ s : ℝ in 𝓝[>] 0, line s ∈ ball 0 (2/10^13) := by
    apply Filter.Eventually.filter_mono nhdsWithin_le_nhds
    exact dz.continuousAt (isOpen_ball.mem_nhds (init.symm ▸ node_interior hq))
  apply ge_of_tendsto (lim.const_mul 2000000)
  filter_upwards [small,self_mem_nhdsWithin] with s hs hp
  have sep := arc_backward_separation d (mem_ball_zero_iff.mp hs).le (node_outer hq)
  have hpos : 0 < s := hp
  simp only [Function.comp_apply,zero_add,init,norm_smul,Real.norm_eq_abs,abs_inv,abs_of_pos hpos]
  have eqn : line s-q=s • h := by simp [line]
  rw [eqn,norm_smul,Real.norm_eq_abs,abs_of_pos hpos] at sep
  calc ‖h‖ = s⁻¹*(s*‖h‖) := by field_simp
       _ ≤ s⁻¹*(2000000*‖d.back 1 (line s)-d.back 1 q‖) := mul_le_mul_of_nonneg_left sep (inv_nonneg.mpr hpos.le)
       _ = _ := by ring

/-- Solve the triangular eight-dimensional Jacobian for arbitrary right hand sides.
Separate component bounds preserve the effect of the downstream defect. -/
theorem multi_join_block_solve (d : FirstJoinData) {q : ProfilePoint} (hq : q ∈ nodeBox) (a b : ProfilePoint) :
    (∃! v : NodePair, -(fderiv ℝ (d.back 1) q v.1)=a ∧ v.2-fderiv ℝ (d.forward 1) q v.1=b) ∧
    ∀ v : NodePair, -(fderiv ℝ (d.back 1) q v.1)=a → v.2-fderiv ℝ (d.forward 1) q v.1=b →
      ‖v.1‖ ≤ 2000000*‖a‖ ∧ ‖v.2‖ ≤ ‖b‖+4000000000000*‖a‖ := by
  obtain ⟨e,he,_⟩ := first_join_right_inverse d hq
  let h := e.symm a
  let A := fderiv ℝ (d.forward 1) q
  have eh : -(fderiv ℝ (d.back 1) q h)=a := by
    change (-fderiv ℝ (d.back 1) q) h=a
    rw [←he]
    exact e.apply_symm_apply a
  have nh := back_jac_lower d hq h
  have na := congrArg norm eh
  rw [norm_neg] at na
  rw [na] at nh
  have bound := (A.le_opNorm h).trans (mul_le_mul (forward_jac_norm d hq) nh (norm_nonneg _) (by norm_num))
  rw [←mul_assoc,show (2000000:ℝ)*2000000=4000000000000 by norm_num] at bound
  have identify (v : NodePair) (hu : -(fderiv ℝ (d.back 1) q v.1)=a) (hv : v.2-A v.1=b) :
      v=(h,b+A h) := by
    have hvh : v.1=h := by
      apply e.injective
      change e.toContinuousLinearMap v.1=e.toContinuousLinearMap h
      rw [he,ContinuousLinearMap.neg_apply,ContinuousLinearMap.neg_apply,hu,eh]
    apply Prod.ext hvh
    simpa only [hvh] using (sub_eq_iff_eq_add.mp hv)
  refine ⟨⟨(h,b+A h),⟨eh,add_sub_cancel_right _ _⟩,fun v hv => identify v hv.1 hv.2⟩,?_⟩
  intro v hu hv
  rw [identify v hu hv]
  exact ⟨nh,(norm_add_le _ _).trans (add_le_add_left bound _)⟩

/-- Both archived endpoint centers have an unconditional downstream defect bound.
The upstream residual varies with the actual tail input. -/
theorem multi_join_center_defect (d : FirstJoinData) {p : CutoffPoint} (hp : p ∈ closedBall blockCenter blockWidth) :
    ‖arcRight-d.forward 1 nodeCenter‖ ≤ 16/10^25 ∧
    ‖arcRight-outerNode d p‖ ≤ 16/10^25+4000000000000*‖firstJoinResidual d (p,nodeCenter)‖ := by
  have c := center_propagation d one_unit
  have endpt : arcChord 1=arcRight := by simp [arcChord]
  rw [endpt,norm_sub_rev] at c
  have e := (multi_join_error d hp (nodeCenter,arcRight) (mem_closedBall_self (by norm_num [nodeWidth]))).2
  exact ⟨c,e.trans (add_le_add_right c _)⟩

theorem multi_join_species (d : FirstJoinData) {p : CutoffPoint} (hp : p ∈ closedBall blockCenter blockWidth)
    {t : ℝ} (ht : t ∈ unitSegment) :
    let w := burntPoint+d.forward t (firstJoinRoot d p)
    7/10^33 ≤ w 2 ∧ 6/10^36 ≤ Real.exp (2*(2+t))*w 3 := by
  let q := firstJoinRoot d p
  let w s := burntPoint+d.forward s q
  have prior := first_join_species d hp one_unit
  change 7/10^33 ≤ (burntPoint+d.back (1-1) q) 2 ∧
    6/10^36 ≤ Real.exp (2*(1+1))*(burntPoint+d.back (1-1) q) 3 at prior
  rw [sub_self,d.retreat.initial] at prior
  have w0 : w 0=burntPoint+q := by simp [w,d.advance.initial]
  have qm := node_outer (ball_subset_closedBall (first_join_root_spec d hp).1)
  have ode : solvesOn (fun _ => profileField leftParam) w 0 1 :=
    fun s hs => (d.advance.trajectory q qm s hs).const_add burntPoint
  have tube s (hs : s ∈ unitSegment) : ‖w s-burntPoint‖ ≤ 1/100000 := by
    simpa only [w,add_sub_cancel_left] using ((matched_nodes_size d hp).2 s hs).trans
      (by norm_num : (12/10^9:ℝ) ≤ 1/100000)
  have j : 0 < (burntPoint+q) 3 := pos_of_mul_pos_right
    (lt_of_lt_of_le (by norm_num : (0:ℝ) < 6/10^36) prior.2) (Real.exp_pos _).le
  have sp := hot_block_species ode tube (w0.symm ▸ lt_of_lt_of_le (by norm_num) prior.1) (w0.symm ▸ j) ht
  rw [w0] at sp
  refine ⟨prior.1.trans sp.1,?_⟩
  rw [mul_add,Real.exp_add,mul_assoc]
  norm_num only at prior ⊢
  exact prior.2.trans (mul_le_mul_of_nonneg_left sp.2 (Real.exp_pos _).le)

end HopfSpec
