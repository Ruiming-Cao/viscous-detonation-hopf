import HopfSpec.LabelVariation

noncomputable section
open Set Metric
open scoped Topology NNReal
namespace HopfSpec.PhaseTube

abbrev F := profileField leftParam
private theorem param_mem : leftParam ∈ Icc leftParam rightParam := ⟨le_rfl,by norm_num [leftParam,rightParam]⟩
private theorem bracket_sub : bracket ⊆ domain := Icc_subset_Icc (by norm_num [start]) (by norm_num)

private theorem marker_exists {c : CutoffPoint} (hc : c∈selectedBox) :
    ∃ s ∈ Ioo leftEnd (-1), orbit c s 0=marker := by
  obtain ⟨_,ode,above,⟨below,_⟩,_,_⟩ := orbit_spec hc
  have order : leftEnd≤ -1 := by norm_num [leftEnd]
  have cont : ContinuousOn (fun t => orbit c t 0) bracket :=
    fun t ht => (hasDerivWithinAt_pi.mp ((ode t (bracket_sub ht)).mono bracket_sub) 0).continuousWithinAt
  have hi := above (-1) ⟨le_rfl,by norm_num⟩
  obtain ⟨s,hs,hit⟩ := intermediate_value_Icc order cont
    (show marker ∈ Icc (orbit c leftEnd 0) (orbit c (-1) 0) from ⟨below.le,hi.le⟩)
  change orbit c s 0=marker at hit
  exact ⟨s,⟨lt_of_le_of_ne hs.1 (by rintro rfl; linarith only [below,hit]),
    lt_of_le_of_ne hs.2 (by rintro rfl; linarith only [hi,hit])⟩,hit⟩

def phase (c : CutoffPoint) : ℝ := by
  classical
  exact if h : c∈selectedBox then Classical.choose (marker_exists h) else -1

theorem phase_spec {c : CutoffPoint} (hc : c∈selectedBox) :
    phase c ∈ Ioo leftEnd (-1) ∧ orbit c (phase c) 0=marker := by
  unfold phase; rw [dif_pos hc]; exact Classical.choose_spec (marker_exists hc)

def trace (d : ℝ) (c : CutoffPoint) := orbit c (phase c-d)
def phaseState (c : CutoffPoint) := orbit c (phase c)
def normalTime (t : ℝ) := t/start

private theorem normal_mem {t : ℝ} (ht : t∈domain) : normalTime t∈unitSegment := by
  have n : start<0 := by norm_num [start,leftEnd]
  exact ⟨div_nonneg_of_nonpos ht.2 n.le,(div_le_iff_of_neg n).2 (by simpa using ht.1)⟩

private theorem run_normal (c : CutoffPoint) (t : ℝ) : run c (normalTime t)=orbit c t := by
  have n : start≠0 := by norm_num [start,leftEnd]
  unfold run normalTime; field_simp

private theorem compare_fixed {K : ℝ≥0} (lip : LipschitzOnWith K scaledField stateBall)
    {x y : CutoffPoint} (hx : x∈selectedBox) (hy : y∈selectedBox) {t : ℝ} (ht : t∈domain) :
    ‖orbit y t-orbit x t‖≤Real.exp K*‖y-x‖ := by
  simpa only [run_normal] using compare_labels lip hx hy (normal_mem ht)

private theorem bm {c : CutoffPoint} (hc : c∈selectedBox) : phase c∈bracket :=
  ⟨(phase_spec hc).1.1.le,(phase_spec hc).1.2.le⟩

theorem phase_lipschitz_bound {K : ℝ≥0} (lip : LipschitzOnWith K scaledField stateBall)
    {x y : CutoffPoint} (hx : x∈selectedBox) (hy : y∈selectedBox) :
    |phase y-phase x|≤(Real.exp K/3)*‖y-x‖ := by
  obtain ⟨_,ode,_,_,box,_⟩ := orbit_spec hy
  have sol : solvesOn (fun _ => F) (orbit y) leftEnd (-1) :=
    fun t ht => (ode t (bracket_sub ht)).mono bracket_sub
  have e := (norm_le_pi_norm (orbit y (phase x)-orbit x (phase x)) 0).trans
    (compare_fixed lip hx hy (bracket_sub (bm hx)))
  change |orbit y (phase x) 0-orbit x (phase x) 0|≤_ at e
  rw [(phase_spec hx).2] at e
  rcases le_total (phase x) (phase y) with h|h
  · have m := (marker_secant param_mem sol box (bm hx) (bm hy) h).1
    rw [(phase_spec hy).2] at m
    rw [abs_of_nonneg (sub_nonneg.mpr h)]
    linarith only [m,(abs_le.mp e).1]
  · have m := (marker_secant param_mem sol box (bm hy) (bm hx) h).1
    rw [(phase_spec hy).2] at m
    rw [abs_of_nonpos (sub_nonpos.mpr h)]
    linarith only [m,(abs_le.mp e).2]

def clockCorrection (v : ProfilePoint) : ProfilePoint →L[ℝ] ℝ :=
  (-(v 0)⁻¹) • ContinuousLinearMap.proj 0

def sectionProjection (v : ProfilePoint) : StateOperator :=
  ContinuousLinearMap.id ℝ ProfilePoint+(clockCorrection v).smulRight v

theorem projection_bounds {v : ProfilePoint} (hv : 3≤v 0) (bv : ‖v‖≤10) (z : ProfilePoint) :
    |clockCorrection v z|≤‖z‖/3 ∧ ‖sectionProjection v z‖≤(13/3)*‖z‖ ∧
    sectionProjection v z 0=0 := by
  have vp : 0<v 0 := by linarith only [hv]
  have eqn : clockCorrection v z= -(z 0/v 0) := by simp [clockCorrection,div_eq_inv_mul]
  have h : |clockCorrection v z|≤‖z‖/3 := by
    rw [eqn,abs_neg,abs_div,abs_of_pos vp]
    exact div_le_div₀ (norm_nonneg _) (norm_le_pi_norm z 0) (by norm_num) hv
  have iden : sectionProjection v z=z+(clockCorrection v z) • v := rfl
  refine ⟨h,?_,?_⟩
  · rw [iden]
    have b := norm_add_le z ((clockCorrection v z) • v)
    rw [norm_smul,Real.norm_eq_abs] at b
    linarith only [b,mul_le_mul h bv (norm_nonneg v) (by positivity)]
  · rw [iden,eqn]; change z 0+ -(z 0/v 0)*v 0=0
    field_simp

private theorem physical_lip {K : ℝ≥0} (lip : LipschitzOnWith K scaledField stateBall)
    {x y : ProfilePoint} (hx : x∈stateBall) (hy : y∈stateBall) :
    ‖F x-F y‖≤K*‖x-y‖ := by
  have h := lip.dist_le_mul x hx y hy
  rw [dist_eq_norm,dist_eq_norm] at h
  change ‖start • F x-start • F y‖≤_ at h
  rw [← smul_sub,norm_smul,Real.norm_eq_abs] at h
  exact (le_mul_of_one_le_left (norm_nonneg _) (by rw [abs_of_nonpos (by norm_num [start,leftEnd] : start≤0)]; norm_num [start,leftEnd])).trans h

private theorem speed_exists : ∃ B : ℝ, 0≤B ∧ ∀ x ∈ stateBall, ‖F x‖≤B := by
  have ct : ContinuousOn F stateBall := by
    intro x hx
    have d := (dist_le_pi_dist x freshPoint 0).trans (show dist x freshPoint≤1/2 from hx)
    change |x 0-1|≤1/2 at d
    exact (ig_profile_smooth (a := leftParam) (by norm_num [leftParam])
      (by linarith only [(abs_le.mp d).1] : 0<x 0)).continuousAt.continuousWithinAt
  obtain ⟨k,h⟩ := (isCompact_closedBall freshPoint (1/2:ℝ)).exists_bound_of_continuousOn ct
  exact ⟨max 0 k,le_max_left ..,fun x hx => (h x hx).trans (le_max_right ..)⟩

private theorem clock_error {K : ℝ≥0} (lip : LipschitzOnWith K scaledField stateBall)
    {B : ℝ} (b₀ : 0≤B) (bd : ∀ u∈stateBall, ‖F u‖≤B) {x y : CutoffPoint}
    (hx : x∈selectedBox) (hy : y∈selectedBox) {p q : ℝ} (hp : p∈domain) (hq : q∈domain) :
    ‖(orbit y q-orbit y p)-(q-p) • F (orbit x p)‖ ≤
      K*(B*|q-p|+Real.exp K*‖y-x‖)*|q-p| := by
  let w := orbit y
  let v := F (orbit x p)
  have oy := (orbit_spec hy).2.1
  have my := (orbit_spec hy).2.2.2.2.2
  have sub : uIcc p q ⊆ domain := uIcc_subset_Icc hp hq
  have near (t : ℝ) (ht : t∈uIcc p q) : |t-p|≤|q-p| := by
    rcases le_total p q with a|a
    · rw [uIcc_of_le a] at ht
      rw [abs_of_nonneg (sub_nonneg.mpr ht.1),abs_of_nonneg (sub_nonneg.mpr a)]
      linarith only [ht.2]
    · rw [uIcc_of_ge a] at ht
      rw [abs_of_nonpos (sub_nonpos.mpr ht.2),abs_of_nonpos (sub_nonpos.mpr a)]
      linarith only [ht.1]
  have d t (ht : t∈uIcc p q) : HasDerivWithinAt (fun t => w t-t • v)
      (F (w t)-v) (uIcc p q) t := by
    simpa only [id_eq,one_smul] using ((oy t (sub ht)).mono sub).sub
      ((hasDerivAt_id t).smul_const v).hasDerivWithinAt
  have b t (ht : t∈uIcc p q) : ‖F (w t)-v‖≤K*(B*|q-p|+Real.exp K*‖y-x‖) := by
    have m := (convex_Icc start 0).norm_image_sub_le_of_norm_hasDerivWithin_le oy
      (fun s hs => bd _ (my s hs)) hp (sub ht)
    have tri := dist_triangle (w t) (w p) (orbit x p)
    simp only [dist_eq_norm] at tri
    have h := tri.trans (add_le_add
      (m.trans (mul_le_mul_of_nonneg_left (near t ht) b₀)) (compare_fixed lip hx hy hp))
    exact (physical_lip lip (my t (sub ht)) ((orbit_spec hx).2.2.2.2.2 p hp)).trans
      (mul_le_mul_of_nonneg_left h K.coe_nonneg)
  have e := (convex_uIcc p q).norm_image_sub_le_of_norm_hasDerivWithin_le d b left_mem_uIcc right_mem_uIcc
  change ‖(w q-q • v)-(w p-p • v)‖≤_ at e
  rw [show (w q-q • v)-(w p-p • v)=(w q-w p)-(q-p) • v by rw [sub_smul]; abel] at e
  exact e

private theorem shifted_mem {c : CutoffPoint} (hc : c∈selectedBox) {d : ℝ} (hd : d∈Icc 0 (1/400:ℝ)) :
    phase c-d ∈ domain := by
  have h := bm hc
  change leftEnd-1/400≤phase c-d ∧ phase c-d≤0
  constructor <;> linarith only [h.1,h.2,hd.1,hd.2]

/-- The state one new block before the true (label-dependent) marker belongs
to the continued part of the orbit for every label, with four rational bounds. -/
theorem first_trace_box {c : CutoffPoint} (hc : c∈selectedBox) :
    phase c-1/400 ∈ Ioo start leftEnd ∧
    trace (1/400) c 0∈Icc (57/100) (69/100) ∧ trace (1/400) c 1∈Icc (23/100) (37/100) ∧
    trace (1/400) c 2∈Icc (85/100) (103/100) ∧ trace (1/400) c 3∈Icc (-(1/100)) (14/100) := by
  obtain ⟨_,_,_,⟨_,stay⟩,box,_⟩ := orbit_spec hc
  have h := (phase_spec hc).1
  have ht : phase c-1/400 ∈ Ioo start leftEnd := by
    constructor
    · unfold start; linarith only [h.1]
    · unfold leftEnd; linarith only [h.2]
  exact ⟨ht,departure_box (box leftEnd ⟨le_rfl,by norm_num [leftEnd]⟩) (stay _ ⟨ht.1.le,ht.2.le⟩)⟩

theorem marker_unique {c : CutoffPoint} (hc : c∈selectedBox) {t : ℝ} (ht : t∈domain)
    (hit : orbit c t 0=marker) : t=phase c := by
  obtain ⟨_,ode,above,⟨below,stay⟩,box,_⟩ := orbit_spec hc
  by_cases left : t≤leftEnd
  · let D := Icc start leftEnd
    have sub : D ⊆ domain := Icc_subset_Icc_right (by norm_num [leftEnd])
    have dd s (hs : s∈D) : HasDerivWithinAt (fun s => orbit c s 0) (F (orbit c s) 0) D s :=
      hasDerivWithinAt_pi.mp ((ode s (sub hs)).mono sub) 0
    have pos s (hs : s∈D) : 0≤F (orbit c s) 0 := by
      let y := orbit c s
      obtain ⟨v,e,_,_⟩ := departure_box (box _ ⟨le_rfl,by norm_num [leftEnd]⟩) (stay s hs)
      have v₀ : 0<y 0 := by linarith only [v.1]
      have p := mul_le_mul v.1 (show 31/100≤1-y 0 by linarith only [v.2]) (by norm_num) v₀.le
      change 0≤profileField leftParam y 0
      rw [profileField_eq_components _ v₀.ne']
      change 0≤gasMomentum (y 0) (y 1)/diffusivity
      apply div_nonneg _ (by norm_num [diffusivity])
      unfold gasMomentum gammaG freshEnergy
      linarith only [p,e.2,v₀.le]
    have growth := (convex_Icc start leftEnd).mul_sub_le_image_sub_of_le_deriv
      (fun s hs => (dd s hs).continuousWithinAt)
      (fun s hs => (dd s (interior_subset hs)).differentiableWithinAt.mono interior_subset)
      (fun s hs => by
        rw [((dd s (interior_subset hs)).hasDerivAt (mem_interior_iff_mem_nhds.mp hs)).deriv]
        exact pos s (interior_subset hs))
      t ⟨ht.1,left⟩ leftEnd ⟨by norm_num [start],le_rfl⟩ left
    change 0*(leftEnd-t)≤orbit c leftEnd 0-orbit c t 0 at growth
    linarith only [growth,below,hit]
  by_cases right : -1≤t
  · exact ((above t ⟨right,ht.2⟩).ne' hit).elim
  have inB : t∈bracket := ⟨(not_le.mp left).le,(not_le.mp right).le⟩
  have sol : solvesOn (fun _ => F) (orbit c) leftEnd (-1) :=
    fun s hs => (ode s (bracket_sub hs)).mono bracket_sub
  rcases le_total t (phase c) with a|a
  · have m := (marker_secant param_mem sol box inB (bm hc) a).1
    rw [hit,(phase_spec hc).2] at m; linarith only [a,m]
  · have m := (marker_secant param_mem sol box (bm hc) inB a).1
    rw [hit,(phase_spec hc).2] at m; linarith only [a,m]

/-- In particular this applies to any instance of the previous 201-row
certificate with the same label. It transfers the phase to the extended orbit. -/
theorem agrees_with_prior_segment {c : CutoffPoint} (hc : c∈selectedBox) {w : ℝ → ProfilePoint}
    (anchor : w 0=coldSlice reverseColdFlux c) (ode : solvesOn (fun _ => F) w leftEnd 0)
    (tube : ∀ t∈Icc leftEnd 0, w t∈stateBall) : EqOn (orbit c) w (Icc leftEnd 0) := by
  obtain ⟨K,_,_,_,lip,_⟩ := uniform_constants
  have lp : LipschitzOnWith K F stateBall := LipschitzOnWith.of_dist_le_mul
    (fun _ hx _ hy => by simpa only [dist_eq_norm] using physical_lip lip hx hy)
  have sub : Icc leftEnd (0:ℝ) ⊆ domain := Icc_subset_Icc_left (by norm_num [start])
  have o := orbit_spec hc
  have so : solvesOn (fun _ => F) (orbit c) leftEnd 0 := fun t ht => (o.2.1 t (sub ht)).mono sub
  exact ODE_solution_unique_of_mem_Icc_left (v := fun _ => F) (s := fun _ => stateBall)
    (fun _ _ => lp) (fun t ht => (so t ht).continuousWithinAt)
    (fun t ht => (so t (Ioc_subset_Icc_self ht)).mono_of_mem_nhdsWithin (Icc_mem_nhdsLE_of_mem ht))
    (fun t ht => o.2.2.2.2.2 t (sub (Ioc_subset_Icc_self ht))) (fun t ht => (ode t ht).continuousWithinAt)
    (fun t ht => (ode t (Ioc_subset_Icc_self ht)).mono_of_mem_nhdsWithin (Icc_mem_nhdsLE_of_mem ht))
    (fun t ht => tube t (Ioc_subset_Icc_self ht)) (o.1.trans anchor.symm)

/-- Uniform quadratic approximation before the marker constraint is used.
The extra term is the displacement of the observing clock in physical coordinates. -/
private theorem shift_remainder {K H : ℝ≥0} (lip : LipschitzOnWith K scaledField stateBall)
    {B : ℝ} (b₀ : 0≤B) (bd : ∀ u∈stateBall, ‖F u‖≤B) {x : CutoffPoint} (hx : x∈selectedBox)
    {M : ℝ → Columns}
    (rem : ∀ t∈unitSegment, ∀ y∈selectedBox, ‖run y t-run x t-M t (y-x)‖≤
      (Real.exp K*(H*(Real.exp K)^2))*‖y-x‖^2)
    {d : ℝ} (hd : d∈Icc 0 (1/400:ℝ)) {y : CutoffPoint} (hy : y∈selectedBox) :
    let p := phase x-d
    ‖(trace d y-trace d x)-(phase y-phase x) • F (trace d x)-M (normalTime p) (y-x)‖≤
      (K*(B*(Real.exp K/3)+Real.exp K)*(Real.exp K/3)+Real.exp K*(H*(Real.exp K)^2))*‖y-x‖^2 := by
  let p := phase x-d
  let q := phase y-d
  have hp : p∈domain := shifted_mem hx hd
  have hq : q∈domain := shifted_mem hy hd
  have e := clock_error lip b₀ bd hx hy hp hq
  have time : q-p=phase y-phase x := by dsimp [p,q]; ring
  rw [time] at e
  have T := phase_lipschitz_bound lip hx hy
  have h₁ := mul_le_mul_of_nonneg_left T b₀
  have h₂ := mul_le_mul_of_nonneg_left (add_le_add_right h₁ (Real.exp K*‖y-x‖)) K.coe_nonneg
  have h₃ := mul_le_mul h₂ T (abs_nonneg _) (by positivity)
  have e' := e.trans h₃
  have a := rem _ (normal_mem hp) y hy
  rw [run_normal,run_normal] at a
  change ‖(orbit y q-orbit x p)-(phase y-phase x) • F (orbit x p)-M (normalTime p) (y-x)‖≤_
  have eqn : (orbit y q-orbit x p)-(phase y-phase x) • F (orbit x p)-M (normalTime p) (y-x) =
      ((orbit y q-orbit y p)-(phase y-phase x) • F (orbit x p))+
      (orbit y p-orbit x p-M (normalTime p) (y-x)) := by abel
  rw [eqn]; exact (norm_add_le ..).trans ((add_le_add e' a).trans_eq (by ring))

def phaseDerivative (x : CutoffPoint) (M : ℝ → Columns) : CutoffPoint →L[ℝ] ℝ :=
  (clockCorrection (F (phaseState x))).comp (M (normalTime (phase x)))
def hitDerivative (x : CutoffPoint) (M : ℝ → Columns) : Columns :=
  (sectionProjection (F (phaseState x))).comp (M (normalTime (phase x)))
def traceDerivative (d : ℝ) (x : CutoffPoint) (M : ℝ → Columns) : Columns :=
  M (normalTime (phase x-d))+(phaseDerivative x M).smulRight (F (trace d x))

private theorem anchored_flux {x : CutoffPoint} (hx : x∈selectedBox) :
    scaledField (run x 0) 3≠0 := by
  rw [(run_spec hx).1]
  let z := coldSlice reverseColdFlux x
  obtain ⟨v,e,_,j⟩ := (cold_slice_eq_iff reverseColdFlux x z).1 rfl
  obtain ⟨vb,eb⟩ := reverse_box_bounds (selected_subset hx)
  have vp : 0<z 0 := by linarith only [v,vb.1]
  have cold : z 1 ≤ ignitionTemp := by
    unfold freshEnergy at e; unfold ignitionTemp; linarith only [e,eb.2]
  change start*profileField leftParam z 3≠0
  rw [profileField_eq_components leftParam vp.ne']
  change start*(rate leftParam*ignition leftParam (z 1)*z 2-(z 0)^2*z 3/diffusivity)≠0
  rw [ignition,if_neg (not_lt.mpr cold),j]
  simp only [mul_zero,zero_mul,zero_sub]
  exact mul_ne_zero (by norm_num [start,leftEnd]) (neg_ne_zero.mpr (div_ne_zero
    (mul_ne_zero (pow_ne_zero 2 vp.ne') (by norm_num [reverseColdFlux])) (by norm_num [diffusivity])))

/-- A variation lost under phase projection would be a pure translation.
Backward uniqueness would then force it to be a translation at the cold inlet,
where the flux component of the flow is nonzero and both label columns have zero flux. -/
theorem hit_injective {K : ℝ≥0} (bd : ∀ z∈stateBall, ‖fderiv ℝ scaledField z‖≤K)
    {x : CutoffPoint} (hx : x∈selectedBox) {M : ℝ → Columns} (m₀ : M 0=inlet)
    (ode : ∀ h, solvesOn (fun t z => fderiv ℝ scaledField (run x t) z) (fun t => M t h) 0 1) :
    Function.Injective (hitDerivative x M) := by
  let r := normalTime (phase x)
  have hr : r∈unitSegment := normal_mem (bracket_sub (bm hx))
  let u := F (phaseState x)
  let A t := fderiv ℝ scaledField (run x t)
  obtain ⟨_,ow,mw⟩ := run_spec hx
  have flow t (ht : t∈unitSegment) : HasDerivWithinAt (fun t => scaledField (run x t))
      (A t (scaledField (run x t))) unitSegment t := by
    have y := mw t ht
    have b := (dist_le_pi_dist (run x t) freshPoint 0).trans (show dist (run x t) freshPoint≤1/2 from y)
    change |run x t 0-1|≤1/2 at b
    have sm := ig_profile_smooth (a := leftParam) (by norm_num [leftParam])
      (by linarith only [(abs_le.mp b).1] : 0<run x t 0)
    have ds : DifferentiableAt ℝ scaledField (run x t) := (sm.differentiableAt (by norm_num)).const_smul start
    exact ds.hasFDerivAt.comp_hasDerivWithinAt t (ow t ht)
  intro h j eqn
  let k := h-j
  have ker : (sectionProjection u) (M r k)=0 := by
    change hitDerivative x M (h-j)=0; rw [map_sub,eqn,sub_self]
  let α := -(clockCorrection u (M r k))/start
  have terminal : M r k=α • scaledField (run x r) := by
    have n : start≠0 := by norm_num [start,leftEnd]
    change M r k+clockCorrection u (M r k) • u=0 at ker
    rw [show run x r=phaseState x from run_normal x (phase x)]
    change M r k=α • (start • u)
    rw [smul_smul,show α*start= -(clockCorrection u (M r k)) from div_mul_cancel₀ _ n,neg_smul]
    exact eq_neg_of_add_eq_zero_left ker
  let g t := α • scaledField (run x t)
  have dg t (ht : t∈unitSegment) : HasDerivWithinAt g (A t (g t)) unitSegment t := by
    simpa only [g,map_smul] using (flow t ht).const_smul α
  have sub : Icc 0 r ⊆ unitSegment := Icc_subset_Icc_right hr.2
  have s₁ : solvesOn (fun t z => A t z) (fun t => M t k) 0 r := fun t ht => (ode k t (sub ht)).mono sub
  have s₂ : solvesOn (fun t z => A t z) g 0 r := fun t ht => (dg t (sub ht)).mono sub
  have eq0 := ODE_solution_unique_of_mem_Icc_left (v := fun t z => A t z) (s := fun _ => univ)
    (K := K) (fun t ht => ((A t).lipschitz.weaken
      (NNReal.coe_le_coe.mp (bd _ (mw t (sub (Ioc_subset_Icc_self ht)))))).lipschitzOnWith)
    (fun t ht => (s₁ t ht).continuousWithinAt)
    (fun t ht => (s₁ t (Ioc_subset_Icc_self ht)).mono_of_mem_nhdsWithin (Icc_mem_nhdsLE_of_mem ht))
    (fun _ _ => mem_univ _) (fun t ht => (s₂ t ht).continuousWithinAt)
    (fun t ht => (s₂ t (Ioc_subset_Icc_self ht)).mono_of_mem_nhdsWithin (Icc_mem_nhdsLE_of_mem ht))
    (fun _ _ => mem_univ _) terminal (left_mem_Icc.mpr hr.1)
  change M 0 k=α • scaledField (run x 0) at eq0
  rw [m₀] at eq0
  have flux := congrFun eq0 3
  change 0=α*scaledField (run x 0) 3 at flux
  have az := (mul_eq_zero.mp flux.symm).resolve_right (anchored_flux hx)
  rw [az,zero_smul] at eq0
  apply sub_eq_zero.mp
  funext i
  fin_cases i
  · exact congrFun eq0 0
  · exact congrFun eq0 1

/-- Derivatives of the actual phase, its state, and all fixed-delay traces on
the first continued block, for every label of the original certified subbox. -/
theorem label_phase_differential :
    ∃ K : ℝ≥0, ∀ x∈selectedBox, ∃ M : ℝ → Columns,
      M 0=inlet ∧
      (∀ h, solvesOn (fun t z => fderiv ℝ scaledField (run x t) z) (fun t => M t h) 0 1) ∧
      (∀ t∈unitSegment, HasFDerivWithinAt (fun y => run y t) (M t) selectedBox x ∧
        ∀ h, ‖M t h‖≤Real.exp (K*t)*‖h‖) ∧
      HasFDerivWithinAt phase (phaseDerivative x M) selectedBox x ∧
      HasFDerivWithinAt phaseState (hitDerivative x M) selectedBox x ∧
      Function.Injective (hitDerivative x M) ∧
      (∀ h, hitDerivative x M h 0=0 ∧
        |phaseDerivative x M h|≤‖M (normalTime (phase x)) h‖/3 ∧
        ‖hitDerivative x M h‖≤(13/3)*‖M (normalTime (phase x)) h‖) ∧
      ∀ d∈Icc (0:ℝ) (1/400), HasFDerivWithinAt (trace d) (traceDerivative d x M) selectedBox x := by
  obtain ⟨K,H,hk,bd,lip,jac⟩ := uniform_constants
  obtain ⟨B,b₀,speed⟩ := speed_exists
  refine ⟨K,?_⟩
  intro x hx
  obtain ⟨M,m₀,ode,m⟩ := orbit_variations hk bd lip jac hx
  let r := normalTime (phase x)
  let v := F (phaseState x)
  have b := phase_box_field param_mem ((orbit_spec hx).2.2.2.2.1 _ (bm hx))
  have vb : 3≤v 0 := b.1
  have vn : ‖v‖≤10 := b.2.2
  let C := K*(B*(Real.exp K/3)+Real.exp K)*(Real.exp K/3)+Real.exp K*(H*(Real.exp K)^2)
  have shift (d : ℝ) (hd : d∈Icc 0 (1/400:ℝ)) (y : CutoffPoint) (hy : y∈selectedBox) :=
    shift_remainder lip b₀ speed hx (fun t ht => (m t ht).2.2) hd hy
  have errs (y : CutoffPoint) (hy : y∈selectedBox) :
      |phase y-phase x-phaseDerivative x M (y-x)|≤(C/3)*‖y-x‖^2 ∧
      ‖phaseState y-phaseState x-hitDerivative x M (y-x)‖≤((13/3)*C)*‖y-x‖^2 := by
    let ds := phase y-phase x
    let z := phaseState y-phaseState x-ds • v-M r (y-x)
    have rz : ‖z‖≤C*‖y-x‖^2 := by
      simpa only [trace,sub_zero] using shift 0 ⟨le_rfl,by norm_num⟩ y hy
    have den : v 0≠0 := by linarith only [vb]
    have clockZ : clockCorrection v z=ds-phaseDerivative x M (y-x) := by
      change -(v 0)⁻¹*((orbit y (phase y) 0-orbit x (phase x) 0)-ds*v 0-M r (y-x) 0)=
        ds-(-(v 0)⁻¹*(M r (y-x) 0))
      rw [(phase_spec hy).2,(phase_spec hx).2]
      field_simp; ring
    have projZ : sectionProjection v z=phaseState y-phaseState x-hitDerivative x M (y-x) := by
      change z+clockCorrection v z • v=_; rw [clockZ]
      change (phaseState y-phaseState x-ds • v-M r (y-x))+
        (ds-phaseDerivative x M (y-x)) • v=phaseState y-phaseState x-
        (M r (y-x)+phaseDerivative x M (y-x) • v)
      simp only [ds,sub_smul]; abel
    have a := projection_bounds vb vn z
    rw [← clockZ,← projZ]
    exact ⟨a.1.trans ((div_le_div_of_nonneg_right rz (by norm_num : (0:ℝ)≤3)).trans_eq (by ring)),
      a.2.1.trans ((mul_le_mul_of_nonneg_left rz (by norm_num : (0:ℝ)≤13/3)).trans_eq (by ring))⟩
  refine ⟨M,m₀,ode,fun t ht => ⟨(m t ht).2.1,(m t ht).1⟩,
    derivative_of_quadratic (fun y hy => (errs y hy).1),derivative_of_quadratic (fun y hy => (errs y hy).2),
    hit_injective bd hx m₀ ode,fun h => ?_,?_⟩
  · have a := projection_bounds vb vn (M r h)
    exact ⟨a.2.2,a.1,a.2.1⟩
  · intro d hd
    apply derivative_of_quadratic (C := C+(C/3)*B)
    intro y hy
    let w := F (trace d x)
    let ds := phase y-phase x
    let z := trace d y-trace d x-ds • w-M (normalTime (phase x-d)) (y-x)
    have e : ‖z‖≤C*‖y-x‖^2 := shift d hd y hy
    have f := (errs y hy).1
    have ww : ‖w‖≤B := speed _ ((orbit_spec hx).2.2.2.2.2 _ (shifted_mem hx hd))
    have eqn : trace d y-trace d x-traceDerivative d x M (y-x)=z+(ds-phaseDerivative x M (y-x)) • w := by
      change _-(M (normalTime (phase x-d)) (y-x)+phaseDerivative x M (y-x) • w)=_
      dsimp only [z]; simp only [ds,sub_smul]; abel
    rw [eqn]
    have n := norm_add_le z ((ds-phaseDerivative x M (y-x)) • w)
    rw [norm_smul,Real.norm_eq_abs] at n
    exact n.trans ((add_le_add e (mul_le_mul f ww (norm_nonneg _)
      ((abs_nonneg _).trans f))).trans_eq (by ring))

end HopfSpec.PhaseTube
