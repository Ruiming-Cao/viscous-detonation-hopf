import HopfSpec.TubeJacobian

noncomputable section
open Set Metric Filter Asymptotics
open scoped Topology NNReal ContDiff
namespace HopfSpec.PhaseTube

abbrev entryBall := closedBall freshPoint (9/20:ℝ)
def stepField (w : ProfilePoint) := (-(1/1000:ℝ)) • F w

private theorem smF {x : ProfilePoint} (hx : x∈stateBall) : ContDiffAt ℝ ∞ F x := by
  have h := (dist_le_pi_dist x freshPoint 0).trans (show dist x freshPoint≤1/2 from hx)
  change |x 0-1|≤1/2 at h
  exact ig_profile_smooth (by norm_num [leftParam]) (by linarith only [(abs_le.mp h).1])

private theorem step_jac {x : ProfilePoint} (hx : x∈stateBall) : ‖fderiv ℝ stepField x‖≤1/5 := by
  unfold stepField
  rw [fderiv_const_smul ((smF hx).differentiableAt (by norm_num))]
  apply (ContinuousLinearMap.opNorm_smul_le ..).trans
  rw [Real.norm_eq_abs]; norm_num [abs_div]; linarith only [(field_tube_bounds hx).2]

private theorem step_lip : LipschitzOnWith (1/5) stepField stateBall :=
  (convex_closedBall ..).lipschitzOnWith_of_nnnorm_fderiv_le
    (fun x hx => ((smF hx).differentiableAt (by norm_num)).const_smul _)
    (fun x hx => NNReal.coe_le_coe.mp (by simpa using step_jac hx))

private theorem nested {x y : ProfilePoint} (hx : x∈entryBall) (hy : y∈closedBall x (1/20:ℝ)) : y∈stateBall :=
  (dist_triangle y x freshPoint).trans (by linarith only [show dist x freshPoint≤9/20 from hx,show dist y x≤1/20 from hy])

private theorem step_exists (x : ProfilePoint) (hx : x∈entryBall) :
    ∃ u, u 0=x ∧ solvesOn (fun _ => stepField) u 0 1 ∧ ∀ t∈unitSegment, u t∈closedBall x (1/20:ℝ) := by
  let p : PicardLindelof ProfilePoint := {
    toFun := fun _ => stepField, tMin := 0, tMax := 1, t₀ := ⟨0,by norm_num,by norm_num⟩,
    x₀ := x, C := 1/20, R := 1/20, L := 1/5,
    isPicardLindelof := {
      ht₀ := ⟨le_rfl,zero_le_one⟩, hR := by norm_num,
      lipschitz := fun _ _ => step_lip.mono (fun _ h => nested hx h),
      cont := fun _ _ => continuousOn_const,
      norm_le := fun _ _ y hy => by
        rw [stepField,norm_smul,Real.norm_eq_abs]; norm_num [abs_div]
        linarith only [(field_tube_bounds (nested hx hy)).1],
      C_mul_le_R := by norm_num } }
  exact picard_in_ball p

def stepFlow (t : ℝ) (x : ProfilePoint) : ProfilePoint := by
  classical
  exact if h : x∈entryBall then Classical.choose (step_exists x h) t else x

private theorem step_spec {x : ProfilePoint} (hx : x∈entryBall) :
    stepFlow 0 x=x ∧ solvesOn (fun _ => stepField) (fun t => stepFlow t x) 0 1 ∧
      ∀ t∈unitSegment, stepFlow t x∈closedBall x (1/20:ℝ) := by
  simpa only [stepFlow,dif_pos hx] using Classical.choose_spec (step_exists x hx)

theorem entry_trace_mem {c : CutoffPoint} (hc : c∈selectedBox) : trace (1/400) c∈entryBall := by
  obtain ⟨_,v,e,z,j⟩ := first_trace_box hc
  apply (dist_pi_le_iff (by norm_num : (0:ℝ)≤9/20)).2
  intro i; fin_cases i <;> simp [freshPoint,freshEnergy,Real.dist_eq,Matrix.cons_val_two,Matrix.cons_val_three] <;>
    apply abs_le.mpr <;> constructor <;> linarith only [v.1,v.2,e.1,e.2,z.1,z.2,j.1,j.2]

private theorem state_mem {x : ProfilePoint} (hx : x∈entryBall) {t : ℝ} (ht : t∈unitSegment) :
    stepFlow t x∈stateBall := nested hx ((step_spec hx).2.2 t ht)

private theorem step_jac_lip : ∃ H : ℝ≥0, LipschitzOnWith H (fderiv ℝ stepField) stateBall := by
  have sm x (hx : x∈stateBall) : ContDiffAt ℝ ∞ stepField x := contDiffAt_const.smul (smF hx)
  have sj x (hx : x∈stateBall) := (sm x hx).fderiv_right (m := 2) (by decide)
  obtain ⟨k,hk⟩ := (isCompact_closedBall freshPoint (1/2:ℝ)).exists_bound_of_continuousOn
    (f := fderiv ℝ (fderiv ℝ stepField)) (fun x hx => ((sj x hx).fderiv_right (m := 1) (by norm_num)).continuousAt.continuousWithinAt)
  exact ⟨k.toNNReal,(convex_closedBall ..).lipschitzOnWith_of_nnnorm_fderiv_le
    (fun x hx => (sj x hx).differentiableAt (by norm_num))
    (fun x hx => NNReal.coe_le_coe.mp ((hk x hx).trans (Real.le_coe_toNNReal _)))⟩

private theorem step_pair {x y : ProfilePoint} (hx : x∈entryBall) (hy : y∈entryBall)
    {t : ℝ} (ht : t∈unitSegment) : ‖stepFlow t y-stepFlow t x‖≤Real.exp 1*‖y-x‖ := by
  let z s := stepFlow s y-stepFlow s x
  let dz s := stepField (stepFlow s y)-stepField (stepFlow s x)
  have d s (hs : s∈unitSegment) : HasDerivWithinAt z (dz s) unitSegment s :=
    ((step_spec hy).2.1 s hs).sub ((step_spec hx).2.1 s hs)
  have b s (hs : s∈unitSegment) : ‖dz s‖≤1*‖z s‖+0 := by
    have h := step_lip.dist_le_mul _ (state_mem hy hs) _ (state_mem hx hs)
    simp only [dist_eq_norm] at h; dsimp [dz,z]; norm_num at h ⊢
    linarith only [h,norm_nonneg (stepFlow s y-stepFlow s x)]
  simpa [z,(step_spec hx).1,(step_spec hy).1] using unit_defect (by norm_num) (by norm_num) d b ht

/-- Unit time of this map represents a displacement of -1/1000 in physical space. -/
theorem step_flow_differential {x : ProfilePoint} (hx : x∈entryBall) :
    ∃ V : ℝ → StateOperator, V 0=ContinuousLinearMap.id ℝ ProfilePoint ∧
      (∀ h, solvesOn (fun t z => fderiv ℝ stepField (stepFlow t x) z) (fun t => V t h) 0 1) ∧
      ∀ t∈unitSegment, HasFDerivWithinAt (stepFlow t) (V t) entryBall x ∧
        ‖V t‖≤5/4 ∧ ∀ h, ‖V t h-h‖≤(t/4)*‖h‖ := by
  obtain ⟨H,jac⟩ := step_jac_lip
  let A t := fderiv ℝ stepField (stepFlow t x)
  have ct : ContinuousOn A unitSegment := jac.continuousOn.comp
    (fun t ht => ((step_spec hx).2.1 t ht).continuousWithinAt) (fun _ h => state_mem hx h)
  obtain ⟨V,init,vb,dv⟩ := unit_linear_flow_bound (1/5) A ct (fun _ h => by simpa using step_jac (state_mem hx h))
  refine ⟨V,init,dv,?_⟩
  have bound t (ht : t∈unitSegment) : ‖V t‖≤5/4 := by
    apply (vb t ht).trans
    apply (Real.exp_le_exp.mpr (show ((1/5:ℝ≥0):ℝ)*t≤1/5 by norm_num; linarith only [ht.2])).trans
    exact (Real.exp_bound_div_one_sub_of_interval (by norm_num : (0:ℝ)≤1/5) (by norm_num)).trans (by norm_num)
  intro t ht
  have rem (y : ProfilePoint) (hy : y∈entryBall) :
      ‖stepFlow t y-stepFlow t x-V t (y-x)‖≤(Real.exp 1*(H*(Real.exp 1)^2))*‖y-x‖^2 := by
    let z s := stepFlow s y-stepFlow s x-V s (y-x)
    let dz s := stepField (stepFlow s y)-stepField (stepFlow s x)-A s (V s (y-x))
    have d s (hs : s∈unitSegment) : HasDerivWithinAt z (dz s) unitSegment s :=
      (((step_spec hy).2.1 s hs).sub ((step_spec hx).2.1 s hs)).sub (dv (y-x) s hs)
    have b s (hs : s∈unitSegment) : ‖dz s‖≤1*‖z s‖+H*(Real.exp 1*‖y-x‖)^2 := by
      have diff w (hw : w∈stateBall) : DifferentiableAt ℝ stepField w :=
        ((smF hw).differentiableAt (by norm_num)).const_smul _
      have e := (quadratic_remainder_on (convex_closedBall ..) diff jac (state_mem hx hs) (state_mem hy hs)).trans
        (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) (step_pair hx hy hs) 2) H.coe_nonneg)
      have iden : dz s=A s (z s)+(stepField (stepFlow s y)-stepField (stepFlow s x)-A s (stepFlow s y-stepFlow s x)) := by
        simp only [dz,z,map_sub]; abel
      rw [iden]
      exact (norm_add_le ..).trans (add_le_add (((A s).le_opNorm _).trans (mul_le_mul_of_nonneg_right
        ((step_jac (state_mem hx hs)).trans (by norm_num)) (norm_nonneg _))) e)
    have q := unit_defect (by norm_num) (by positivity) d b ht
    have z0 : z 0=0 := by simp [z,init,(step_spec hx).1,(step_spec hy).1]
    rw [z0,norm_zero,zero_add] at q
    exact q.trans_eq (by ring)
  refine ⟨?_,bound t ht,?_⟩
  · apply (hasFDerivAtFilter_iff_isLittleO).2
    apply isLittleO_iff.mpr
    intro ε he
    let C := Real.exp 1*(H*(Real.exp 1)^2)
    have small : ∀ᶠ y in 𝓝 x, C*‖y-x‖<ε := by
      have ct' : Continuous (fun y : ProfilePoint => C*‖y-x‖) := by fun_prop
      exact ct'.continuousAt (Iio_mem_nhds (by simpa using he : C*‖x-x‖<ε))
    filter_upwards [small.filter_mono nhdsWithin_le_nhds,self_mem_nhdsWithin] with y hy hs
    exact (rem y hs).trans ((show C*‖y-x‖^2=C*‖y-x‖*‖y-x‖ by ring) ▸ mul_le_mul_of_nonneg_right hy.le (norm_nonneg _))
  · intro h
    have b s (hs : s∈unitSegment) : ‖A s (V s h)‖≤(1/4)*‖h‖ := by
      apply ((A s).le_opNorm _).trans
      apply (mul_le_mul (step_jac (state_mem hx hs)) (((V s).le_opNorm h).trans
        (mul_le_mul_of_nonneg_right (bound s hs) (norm_nonneg _))) (norm_nonneg _) (by norm_num)).trans
      linarith
    have k := (convex_Icc (0:ℝ) 1).norm_image_sub_le_of_norm_hasDerivWithin_le (dv h) b
      (left_mem_Icc.mpr zero_le_one) ht
    simpa [init,Real.norm_eq_abs,abs_of_nonneg ht.1,div_eq_mul_inv,mul_comm,mul_left_comm,mul_assoc] using k

/-- Euler's affine center and the state displacement for the same step as the variational map. -/
theorem step_state_enclosure {x : ProfilePoint} (hx : x∈entryBall) {t : ℝ} (ht : t∈unitSegment) :
    ‖stepFlow t x-x‖≤t/20 ∧ ‖stepFlow t x-x-t • stepField x‖≤t/100 := by
  have ode := (step_spec hx).2.1
  have speed s (hs : s∈unitSegment) : ‖stepField (stepFlow s x)‖≤1/20 := by
    rw [stepField,norm_smul,Real.norm_eq_abs]; norm_num [abs_div]
    linarith only [(field_tube_bounds (state_mem hx hs)).1]
  have z : (0:ℝ)∈unitSegment := ⟨le_rfl,zero_le_one⟩
  have k := (convex_Icc (0:ℝ) 1).norm_image_sub_le_of_norm_hasDerivWithin_le ode speed z ht
  have d s (hs : s∈unitSegment) : HasDerivWithinAt (fun s => stepFlow s x-s • stepField x)
      (stepField (stepFlow s x)-stepField x) unitSegment s := by
    simpa using (ode s hs).sub (((hasDerivAt_id s).smul_const (stepField x)).hasDerivWithinAt)
  have b s (hs : s∈unitSegment) : ‖stepField (stepFlow s x)-stepField x‖≤1/100 := by
    have xmem : x∈stateBall := nested hx (mem_closedBall_self (by norm_num))
    have h := step_lip.dist_le_mul _ (state_mem hx hs) _ xmem
    rw [dist_eq_norm] at h
    have r : dist (stepFlow s x) x≤1/20 := (step_spec hx).2.2 s hs
    exact h.trans ((mul_le_mul_of_nonneg_left r (by positivity)).trans (by norm_num))
  have k' := (convex_Icc (0:ℝ) 1).norm_image_sub_le_of_norm_hasDerivWithin_le d b z ht
  have eqn : stepFlow t x-x-t • stepField x=stepFlow t x-t • stepField x-x := by abel
  rw [eqn]
  simpa [Real.norm_eq_abs,abs_of_nonneg ht.1,(step_spec hx).1,div_eq_mul_inv,mul_comm] using And.intro k k'

private theorem start_jac {x : ProfilePoint} (hx : x∈stateBall) : ‖fderiv ℝ scaledField x‖≤201 := by
  unfold scaledField
  rw [fderiv_const_smul ((smF hx).differentiableAt (by norm_num))]
  apply (ContinuousLinearMap.opNorm_smul_le ..).trans
  rw [Real.norm_eq_abs,abs_of_neg (by norm_num [start,leftEnd] : start<0)]
  unfold start leftEnd; linarith only [(field_tube_bounds hx).2]

private theorem original_columns_bound {c : CutoffPoint} (hc : c∈selectedBox) {M : ℝ → Columns}
    (init : M 0=inlet) (ode : ∀ h, solvesOn (fun t z => fderiv ℝ scaledField (run c t) z) (fun t => M t h) 0 1)
    {t : ℝ} (ht : t∈unitSegment) (h : CutoffPoint) : ‖M t h‖≤(3:ℝ)^201*‖h‖ := by
  have b s (hs : s∈unitSegment) : ‖fderiv ℝ scaledField (run c s) (M s h)‖≤201*‖M s h‖+0 := by
    rw [add_zero]; exact ((fderiv ℝ scaledField (run c s)).le_opNorm _).trans
      (mul_le_mul_of_nonneg_right (start_jac ((run_spec hc).2.2 s hs)) (norm_nonneg _))
  have r := unit_defect (by norm_num) (by norm_num) (ode h) b ht
  rw [init,add_zero] at r
  have e : Real.exp 201≤(3:ℝ)^201 := by
    have e1 : Real.exp 1≤3 := (expCheck_sound (I := NonemptyInterval.pure 1)
      (J := ⟨(0,3),by decide⟩) (m := 10) (n := 4) (by decide +kernel) (x := (1:ℝ)) ⟨by norm_num,by norm_num⟩).2
    simpa only [←Real.exp_nat_mul,Nat.cast_ofNat,mul_one] using pow_le_pow_left₀ (Real.exp_pos _).le e1 201
  exact r.trans (mul_le_mul e (inlet_bound h) (norm_nonneg _) (by positivity))

/-- A numerical enclosure of both actual input columns at the certified moving trace. -/
theorem entry_trace_differential {c : CutoffPoint} (hc : c∈selectedBox) :
    ∃ J : Columns, HasFDerivWithinAt (trace (1/400)) J selectedBox c ∧
      ∀ h, ‖J h‖≤18*(3:ℝ)^201*‖h‖ := by
  obtain ⟨_,all⟩ := label_phase_differential
  obtain ⟨M,init,ode,_,_,_,_,proj,tr⟩ := all c hc
  refine ⟨traceDerivative (1/400) c M,tr _ ⟨by norm_num,le_rfl⟩,?_⟩
  have mem {t : ℝ} (ht : t∈domain) : normalTime t∈unitSegment := by
    have n : start<0 := by norm_num [start,leftEnd]
    exact ⟨div_nonneg_of_nonpos ht.2 n.le,(div_le_iff_of_neg n).2 (by simpa using ht.1)⟩
  have ph := (phase_spec hc).1
  have pos : phase c∈domain := ⟨(by norm_num [start] : start≤leftEnd).trans ph.1.le,ph.2.le.trans (by norm_num)⟩
  have pos' := (first_trace_box hc).1
  intro h
  let B := (3:ℝ)^201*‖h‖
  have a : ‖M (normalTime (phase c)) h‖≤B := original_columns_bound hc init ode (mem pos) h
  have a' : ‖M (normalTime (phase c-1/400)) h‖≤B := original_columns_bound hc init ode
    (mem ⟨pos'.1.le,pos'.2.le.trans (by norm_num [leftEnd])⟩) h
  have ds : |phaseDerivative c M h|≤B/3 := ((proj h).2.1).trans (by linarith only [a])
  have normF := (field_tube_bounds (x := trace (1/400) c)
    (nested (entry_trace_mem hc) (mem_closedBall_self (by norm_num)))).1
  change ‖M _ h+phaseDerivative c M h • F (trace (1/400) c)‖≤_
  apply (norm_add_le ..).trans
  rw [norm_smul,Real.norm_eq_abs]
  have b0 : 0≤B := mul_nonneg (pow_nonneg (by norm_num) _) (norm_nonneg _)
  have p := mul_le_mul ds normF (norm_nonneg _) (div_nonneg b0 (by norm_num))
  change _≤18*(3:ℝ)^201*‖h‖
  linarith only [a',p,b0,show 18*(3:ℝ)^201*‖h‖=18*B by unfold B; ring]


/-- Coordinate enclosures at successive nodes. The tighter volume budget is
needed to keep each of the first three inputs in the domain of the flow. -/
def nodeBox (n : ℕ) (w : ProfilePoint) : Prop :=
  w 0∈Icc (57/100-(n:ℝ)/100) (69/100+(n:ℝ)/100) ∧ w 1∈Icc (23/100-(n:ℝ)/20) (37/100+(n:ℝ)/20) ∧
  w 2∈Icc (85/100-(n:ℝ)/20) (103/100+(n:ℝ)/20) ∧ w 3∈Icc (-(1/100)-(n:ℝ)/20) (14/100+(n:ℝ)/20)

private theorem node_entry {n : ℕ} (hn : n≤2) {x : ProfilePoint} (hx : nodeBox n x) : x∈entryBall := by
  obtain ⟨v,e,z,j⟩ := hx
  have b : (n:ℝ)≤2 := by exact_mod_cast hn
  apply (dist_pi_le_iff (by norm_num : (0:ℝ)≤9/20)).2
  intro i; fin_cases i <;> simp [freshPoint,freshEnergy,Real.dist_eq,Matrix.cons_val_two,Matrix.cons_val_three] <;>
    apply abs_le.mpr <;> constructor <;> linarith only [v.1,v.2,e.1,e.2,z.1,z.2,j.1,j.2,b]

theorem step_node_box {n : ℕ} (hn : n≤2) {x : ProfilePoint} (hx : nodeBox n x) {t : ℝ} (ht : t∈unitSegment) :
    nodeBox (n+1) (stepFlow t x) := by
  have xe := node_entry hn hx
  obtain ⟨v,e,z,j⟩ := hx
  have b : (n:ℝ)≤2 := by exact_mod_cast hn
  have r s (hs : s∈unitSegment) (i : Fin 4) : |stepFlow s x i-x i|≤1/20 :=
    (dist_le_pi_dist _ _ i).trans ((step_spec xe).2.2 s hs)
  have d s (hs : s∈unitSegment) := hasDerivWithinAt_pi.mp ((step_spec xe).2.1 s hs) 0
  have speed s (hs : s∈unitSegment) : ‖stepField (stepFlow s x) 0‖≤1/100 := by
    let y := stepFlow s x
    have v1 := abs_le.mp (r s hs 0)
    have e1 := abs_le.mp (r s hs 1)
    have vp : 0<y 0 := by linarith only [v1.1,v.1,b]
    have v2 : y 0≤1 := by linarith only [v1.2,v.2,b]
    have pos := mul_nonneg vp.le (sub_nonneg.mpr v2)
    have ep : 0≤y 1 := by linarith only [e1.1,e.1,b]
    have eb : y 1≤1 := by linarith only [e1.2,e.2,b]
    change |(-(1/1000:ℝ))*(profileField leftParam y 0)|≤1/100
    rw [profileField_eq_components _ vp.ne']
    change |(-(1/1000:ℝ))*(gasMomentum (y 0) (y 1)/diffusivity)|≤1/100
    unfold gasMomentum diffusivity gammaG freshEnergy
    apply abs_le.mpr; constructor <;> nlinarith only [sq_nonneg (y 0-1/2),pos,ep,eb,vp.le,v2]
  have k := (convex_Icc (0:ℝ) 1).norm_image_sub_le_of_norm_hasDerivWithin_le d speed
    (left_mem_Icc.mpr zero_le_one) ht
  simp only [(step_spec xe).1,Real.norm_eq_abs,sub_zero,abs_of_nonneg ht.1] at k
  have d0 := abs_le.mp k
  have d1 := abs_le.mp (r t ht 1)
  have d2 := abs_le.mp (r t ht 2)
  have d3 := abs_le.mp (r t ht 3)
  unfold nodeBox
  push_cast
  refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩⟩ <;>
    linarith only [v.1,v.2,e.1,e.2,z.1,z.2,j.1,j.2,d0.1,d0.2,d1.1,d1.2,d2.1,d2.2,d3.1,d3.2,ht.2]

def stepNode : ℕ → CutoffPoint → ProfilePoint
  | 0, c => trace (1/400) c
  | n+1, c => stepFlow 1 (stepNode n c)

theorem step_nodes_enclosed {c : CutoffPoint} (hc : c∈selectedBox) {n : ℕ} (hn : n≤3) :
    nodeBox n (stepNode n c) := by
  induction n with
  | zero => simpa [nodeBox,stepNode] using (first_trace_box hc).2
  | succ n ih =>
    exact step_node_box (by omega) (ih (by omega)) (right_mem_Icc.mpr zero_le_one)

def nodeClock (n : ℕ) : ℝ := 1/400+(n:ℝ)/1000

private theorem local_clock_ode {n : ℕ} {x : ProfilePoint} (hx : x∈entryBall) :
    solvesOn (fun _ y => -F y) (fun d => stepFlow (1000*(d-nodeClock n)) x) (nodeClock n) (nodeClock (n+1)) := by
  have maps : MapsTo (fun d => 1000*(d-nodeClock n)) (Icc (nodeClock n) (nodeClock (n+1))) unitSegment := by
    intro d hd; obtain ⟨l,u⟩ := hd; unfold nodeClock at l u ⊢; push_cast at u
    constructor <;> linarith only [l,u]
  intro d hd
  have dt : HasDerivAt (fun d => 1000*(d-nodeClock n)) 1000 d := by
    simpa using ((hasDerivAt_id d).sub_const (nodeClock n)).const_mul (1000:ℝ)
  have a := ((step_spec hx).2.1 _ (maps hd)).scomp d dt.hasDerivWithinAt maps
  convert a using 1
  change -F _=(1000:ℝ) • ((-(1/1000:ℝ)) • F _)
  rw [smul_smul]; norm_num

/-- A single orbit in physical reverse distance, identified pointwise with
every normalized block, including both sides of each join. -/
theorem step_nodes_orbit {c : CutoffPoint} (hc : c∈selectedBox) {n : ℕ} (hn : n≤3) :
    ∃ w, solvesOn (fun _ y => -F y) w (nodeClock 0) (nodeClock n) ∧
      w (nodeClock 0)=trace (1/400) c ∧ w (nodeClock n)=stepNode n c ∧
      ∀ k<n, ∀ t∈unitSegment, w (nodeClock k+t/1000)=stepFlow t (stepNode k c) := by
  induction n with
  | zero =>
    have x := entry_trace_mem hc
    have sub : Icc (nodeClock 0) (nodeClock 0) ⊆ Icc (nodeClock 0) (nodeClock 1) := Icc_subset_Icc_right (by norm_num [nodeClock])
    refine ⟨fun d => stepFlow (1000*(d-nodeClock 0)) (trace (1/400) c),
      fun d hd => (local_clock_ode x d (sub hd)).mono sub,?_,?_,by simp⟩ <;> simpa [stepNode] using (step_spec x).1
  | succ n ih =>
    obtain ⟨w,ow,w0,wn,rep⟩ := ih (by omega)
    have hn' : n≤2 := by omega
    have hx := node_entry hn' (step_nodes_enclosed hc (n := n) (by omega))
    let v d := stepFlow (1000*(d-nodeClock n)) (stepNode n c)
    have a : nodeClock 0≤nodeClock n := by unfold nodeClock; norm_num; positivity
    have b : nodeClock n≤nodeClock (n+1) := by unfold nodeClock; push_cast; linarith
    have eqn : v (nodeClock n)=w (nodeClock n) := by simpa [v,wn] using (step_spec hx).1
    obtain ⟨W,o,l,r⟩ := joinExactSegments a b ow (local_clock_ode hx) eqn
    refine ⟨W,o,(l ⟨le_rfl,a⟩).trans w0,?_,?_⟩
    · rw [r ⟨b,le_rfl⟩]
      have h : 1000*(nodeClock (n+1)-nodeClock n)=1 := by unfold nodeClock; push_cast; ring
      simp only [h,stepNode]
    · intro k hk t ht
      by_cases h : k<n
      · have d : (k:ℝ)+1≤n := by exact_mod_cast (show k+1≤n by omega)
        apply (l _).trans (rep k h t ht)
        unfold nodeClock; simp only [Nat.cast_zero,zero_div,add_zero]
        constructor <;> linarith only [Nat.cast_nonneg (α := ℝ) k,d,ht.1,ht.2]
      · have eqk : k=n := by omega
        subst k
        have mem : nodeClock n+t/1000∈Icc (nodeClock n) (nodeClock (n+1)) := by
          unfold nodeClock; push_cast; constructor <;> linarith only [ht.1,ht.2]
        rw [r mem]; change stepFlow (1000*(nodeClock n+t/1000-nodeClock n)) _=_
        rw [show 1000*(nodeClock n+t/1000-nodeClock n)=t by ring]

/-- The same initial label derivative is propagated along all three blocks. -/
theorem step_nodes_differential {c : CutoffPoint} (hc : c∈selectedBox) :
    ∃ J : ℕ → Columns, (∀ n≤3, HasFDerivWithinAt (stepNode n) (J n) selectedBox c) ∧
      (∀ h, ‖J 0 h‖≤18*(3:ℝ)^201*‖h‖) ∧
      ∀ n<3, ∃ V : ℝ → StateOperator, V 0=ContinuousLinearMap.id ℝ ProfilePoint ∧
        J (n+1)=(V 1).comp (J n) ∧
        (∀ h, solvesOn (fun t z => fderiv ℝ stepField (stepFlow t (stepNode n c)) z) (fun t => V t h) 0 1) ∧
        ∀ t∈unitSegment, let P := (V t).comp (J n)
          HasFDerivWithinAt (fun b => stepFlow t (stepNode n b)) P selectedBox c ∧
          ∀ h, ‖P h-J n h‖≤(t/4)*‖J n h‖ ∧ ‖P h‖≤(5/4)*‖J n h‖ := by
  classical
  obtain ⟨j0,d0,b0⟩ := entry_trace_differential hc
  have en {n : ℕ} (hn : n<3) {y : CutoffPoint} (hy : y∈selectedBox) : stepNode n y∈entryBall :=
    node_entry (by omega) (step_nodes_enclosed hy (by omega))
  let V (n : ℕ) := if h : n<3 then Classical.choose (step_flow_differential (en h hc)) else fun _ => (0:StateOperator)
  have spec n (hn : n<3) := Classical.choose_spec (step_flow_differential (en hn hc))
  let J : ℕ → Columns := Nat.rec j0 (fun n prev => (V n 1).comp prev)
  have dj n (hn : n≤3) : HasFDerivWithinAt (stepNode n) (J n) selectedBox c := by
    induction n with
    | zero => exact d0
    | succ n ih =>
      have h : n<3 := by omega
      have der := ((spec n h).2.2 1 (right_mem_Icc.mpr zero_le_one)).1
      simpa only [J,V,dif_pos h,stepNode,Nat.rec_add_one] using der.comp c (ih (by omega)) (fun _ hy => en h hy)
  refine ⟨J,dj,b0,?_⟩
  intro n hn
  have hv : V n=Classical.choose (step_flow_differential (en hn hc)) := dif_pos hn
  refine ⟨V n,hv ▸ (spec n hn).1,rfl,hv ▸ (spec n hn).2.1,?_⟩
  intro t ht
  have h := (spec n hn).2.2 t ht
  rw [←hv] at h
  refine ⟨h.1.comp c (dj n (by omega)) (fun _ hy => en hn hy),?_⟩
  intro u
  exact ⟨h.2.2 (J n u),((V n t).le_opNorm _).trans (mul_le_mul_of_nonneg_right h.2.1 (norm_nonneg _))⟩

/-- Convert the reversed blocks back to the original spatial coordinate and
identify their common part with the entire previously certified finite orbit. -/
theorem three_step_physical_extension {c : CutoffPoint} (hc : c∈selectedBox) :
    phase c-11/2000<start ∧ ∃ W,
      solvesOn (fun _ => F) W (phase c-11/2000) 0 ∧ EqOn W (orbit c) domain ∧
      W (phase c-11/2000)=stepNode 3 c ∧
      ∀ n<3, ∀ t∈unitSegment,
        W (phase c-(nodeClock n+t/1000))=stepFlow t (stepNode n c) := by
  obtain ⟨w,ode,iw,fw,rep⟩ := step_nodes_orbit hc (n := 3) (by decide)
  let p := phase c
  have n0 : nodeClock 0=1/400 := by norm_num [nodeClock]
  have n3 : nodeClock 3=11/2000 := by norm_num [nodeClock]
  rw [n0,n3] at ode
  rw [n0] at iw
  rw [n3] at fw
  have left : p-11/2000<start := by
    unfold start leftEnd; linarith only [(phase_spec hc).1.2]
  have prev := (first_trace_box hc).1
  have h0 : p-1/400≤0 := prev.2.le.trans (by norm_num [leftEnd])
  have rr : p-11/2000≤p-1/400 := by linarith
  let v s := w (p-s)
  have maps : MapsTo (fun s => p-s) (Icc (p-11/2000) (p-1/400)) (Icc (1/400) (11/2000)) := by
    intro s hs; constructor <;> linarith only [hs.1,hs.2]
  have so : solvesOn (fun _ => F) v (p-11/2000) (p-1/400) := by
    intro s hs
    have dt : HasDerivAt (fun s => p-s) (-1) s := by simpa using (hasDerivAt_id s).const_sub p
    simpa [v] using (ode _ (maps hs)).scomp s dt.hasDerivWithinAt maps
  have sub : Icc (p-1/400) (0:ℝ) ⊆ domain := Icc_subset_Icc_left prev.1.le
  have op := orbit_spec hc
  have sb : solvesOn (fun _ => F) (orbit c) (p-1/400) 0 := fun s hs => (op.2.1 s (sub hs)).mono sub
  have join : orbit c (p-1/400)=v (p-1/400) := by simpa [v,trace,p] using iw.symm
  obtain ⟨W,sl,l,r⟩ := joinExactSegments rr h0 so sb join
  have repW n (hn : n<3) t (ht : t∈unitSegment) :
      W (p-(nodeClock n+t/1000))=stepFlow t (stepNode n c) := by
    have b : (n:ℝ)≤2 := by exact_mod_cast (show n≤2 by omega)
    have h : p-(nodeClock n+t/1000)∈Icc (p-11/2000) (p-1/400) := by
      unfold nodeClock; constructor <;> linarith only [Nat.cast_nonneg (α := ℝ) n,b,ht.1,ht.2]
    rw [l h]; simpa [v] using rep n hn t ht
  have contube {d : ℝ} (hd : d∈Icc (1/400:ℝ) (11/2000)) : w d∈stateBall := by
    have cover (n : ℕ) (hn : n<3) (h : d∈Icc (nodeClock n) (nodeClock (n+1))) : w d∈stateBall := by
      let t := 1000*(d-nodeClock n)
      have ht : t∈unitSegment := by
        obtain ⟨lh,rh⟩ := h; unfold nodeClock at lh rh; push_cast at rh
        constructor <;> dsimp [t,nodeClock] <;> linarith only [lh,rh]
      have eqn : d=nodeClock n+t/1000 := by dsimp [t]; ring
      rw [eqn,rep n hn t ht]
      exact state_mem (node_entry (by omega) (step_nodes_enclosed hc (by omega))) ht
    by_cases h1 : d≤nodeClock 1
    · exact cover 0 (by decide) ⟨n0 ▸ hd.1,h1⟩
    by_cases h2 : d≤nodeClock 2
    · exact cover 1 (by decide) ⟨(not_le.mp h1).le,h2⟩
    exact cover 2 (by decide) ⟨(not_le.mp h2).le,n3 ▸ hd.2⟩
  have oldSub : domain ⊆ Icc (p-11/2000) 0 := Icc_subset_Icc_left left.le
  have sw : solvesOn (fun _ => F) W start 0 := fun s hs => (sl s (oldSub hs)).mono oldSub
  have tube s (hs : s∈domain) : W s∈stateBall := by
    rcases le_total s (p-1/400) with h|h
    · have k : s∈Icc (p-11/2000) (p-1/400) := ⟨(oldSub hs).1,h⟩
      rw [l k]; exact contube (maps k)
    · rw [r ⟨h,hs.2⟩]; exact op.2.2.2.2.2 s hs
  have lip : LipschitzOnWith 200 F stateBall :=
    (convex_closedBall ..).lipschitzOnWith_of_nnnorm_fderiv_le (fun x hx => (smF hx).differentiableAt (by norm_num))
      (fun x hx => NNReal.coe_le_coe.mp (field_tube_bounds hx).2)
  have agree : EqOn W (orbit c) domain := ODE_solution_unique_of_mem_Icc_left (v := fun _ => F)
    (s := fun _ => stateBall) (fun _ _ => lip) (fun s hs => (sw s hs).continuousWithinAt)
    (fun s hs => (sw s (Ioc_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsLE_of_mem hs))
    (fun s hs => tube s (Ioc_subset_Icc_self hs)) (fun s hs => (op.2.1 s hs).continuousWithinAt)
    (fun s hs => (op.2.1 s (Ioc_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsLE_of_mem hs))
    (fun s hs => op.2.2.2.2.2 s (Ioc_subset_Icc_self hs)) (r ⟨h0,le_rfl⟩)
  refine ⟨left,W,sl,agree,?_,repW⟩
  rw [l ⟨le_rfl,rr⟩]; simpa [v] using fw

/-- Two-sided distortion of each true label variation over the full three-step continuation. -/
theorem three_step_endpoint_columns {c : CutoffPoint} (hc : c∈selectedBox) :
    ∃ A B : Columns, HasFDerivWithinAt (trace (1/400)) A selectedBox c ∧
      HasFDerivWithinAt (stepNode 3) B selectedBox c ∧
      ∀ h, ‖A h‖≤18*(3:ℝ)^201*‖h‖ ∧ (27/64)*‖A h‖≤‖B h‖ ∧ ‖B h‖≤(125/64)*‖A h‖ := by
  obtain ⟨J,dj,b,chain⟩ := step_nodes_differential hc
  have each n (hn : n<3) (h : CutoffPoint) :
      (3/4)*‖J n h‖≤‖J (n+1) h‖ ∧ ‖J (n+1) h‖≤(5/4)*‖J n h‖ := by
    obtain ⟨V,_,next,_,est⟩ := chain n hn
    obtain ⟨e,u⟩ := (est 1 (right_mem_Icc.mpr zero_le_one)).2 h
    rw [←next] at e u
    have k := norm_sub_norm_le (J n h) (J (n+1) h)
    rw [norm_sub_rev] at k
    exact ⟨by linarith only [k,e],u⟩
  refine ⟨J 0,J 3,dj 0 (by decide),dj 3 (by decide),?_⟩
  intro h
  obtain ⟨a0,b0⟩ := each 0 (by decide) h
  obtain ⟨a1,b1⟩ := each 1 (by decide) h
  obtain ⟨a2,b2⟩ := each 2 (by decide) h
  exact ⟨b h,by linarith only [a0,a1,a2],by linarith only [b0,b1,b2]⟩

end HopfSpec.PhaseTube
