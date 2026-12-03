import HopfSpec.IgnitionTable
import HopfSpec.PhaseSection
import Mathlib.Analysis.SpecialFunctions.SmoothTransition

noncomputable section
open Set Filter Metric
open scoped Topology ContDiff
namespace HopfSpec

theorem ignition_all_smooth {a : ℝ} (ha : 0<a) : ContDiff ℝ ∞ (ignition a) := by
  have eqn : ignition a = fun T => expNegInvGlue ((T-ignitionTemp)/a) := by
    funext T
    by_cases h : ignitionTemp < T
    · rw [ignition,if_pos h,expNegInvGlue,if_neg (not_le.mpr (div_pos (sub_pos.mpr h) ha))]
      congr 1
      rw [inv_div,neg_div]
    · rw [ignition,if_neg h,expNegInvGlue,if_pos (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr (not_lt.mp h)) ha.le)]
  rw [eqn]
  exact expNegInvGlue.contDiff.comp ((contDiff_id.sub contDiff_const).div_const a)

theorem ig_profile_smooth {a : ℝ} (ha : 0<a) {x : ProfilePoint} (hv : 0<x 0) :
    ContDiffAt ℝ ∞ (profileField a) x := by
  let f (w : ProfilePoint) : ProfilePoint := ![gasMomentum (w 0) (w 1)/diffusivity,
    w 0*gasEnergy (w 0) (w 1) (w 2) (w 3)/diffusivity,(w 0)^2*w 3/diffusivity,
    rate a*ignition a (w 1)*w 2-(w 0)^2*w 3/diffusivity]
  have eqn : profileField a =ᶠ[𝓝 x] f := by
    filter_upwards [(continuous_apply (0 : Fin 4) (π := fun _ => ℝ)).continuousAt (Ioi_mem_nhds hv)] with z hz
    exact profileField_eq_components a (show 0<z 0 from hz).ne'
  apply ContDiffAt.congr_of_eventuallyEq _ eqn
  apply contDiffAt_pi.mpr
  have X (i : Fin 4) : ContDiffAt ℝ ∞ (fun w : ProfilePoint => w i) x := (contDiff_apply ℝ ℝ i).contDiffAt
  have C (r : ℝ) : ContDiffAt ℝ ∞ (fun _ : ProfilePoint => r) x := contDiffAt_const
  have v := (X 0).sub (C 1)
  have m := (((X 0).mul v).add ((C gammaG).mul ((X 1).sub ((C freshEnergy).mul (X 0))))).neg
  have e := ((((v.pow 2).div_const 2).sub ((X 1).sub (C freshEnergy))).sub
    ((C (gammaG*freshEnergy)).mul v)).sub ((C heat).mul (((X 2).add (X 3)).sub (C 1)))
  have j := (((X 0).pow 2).mul (X 3)).div_const diffusivity
  intro i
  fin_cases i
  · exact m.div_const diffusivity
  · exact ((X 0).mul e).div_const diffusivity
  · exact j
  · exact (((C (rate a)).mul ((ignition_all_smooth ha).contDiffAt.comp x (X 1))).mul (X 2)).sub j

/-- A transverse threshold state admits a genuine hot interval in the reversed equation. -/
theorem ig_hot_departure {a : ℝ} (ha : 0<a) {x : ProfilePoint}
    (hv : 0<x 0) (atTemp : x 1=ignitionTemp) (sign : 0 < (-profileField a x) 1) (p : ℝ) :
    ∃ R>p, ∃ v, v p=x ∧ solvesOn (fun _ y => -profileField a y) v p R ∧
      ∀ t ∈ Ioc p R, ignitionTemp < v t 1 := by
  have sm := (ig_profile_smooth ha hv).neg
  obtain ⟨v,init,ε,he,ode⟩ := exists_forall_hasDerivAt_Ioo_eq_of_contDiffAt p (sm.of_le (by norm_cast))
  have hp : p ∈ Ioo (p-ε) (p+ε) := ⟨by linarith,by linarith⟩
  have ct := (ode p hp).continuousAt
  have near : ∀ᶠ t in 𝓝 p, 0 < (-profileField a (v t)) 1 := by
    have s : ContinuousAt (fun y => (-profileField a y) 1) x :=
      (continuous_apply (1 : Fin 4)).continuousAt.comp sm.continuousAt
    have ss := (s.tendsto (Ioi_mem_nhds sign))
    rw [← init] at ss
    exact ct.tendsto ss
  obtain ⟨δ,hd,ball⟩ := Metric.mem_nhds_iff.mp (near.and (Ioo_mem_nhds hp.1 hp.2))
  let R := p+δ/2
  have pr : p<R := by dsimp [R]; linarith
  have inside t (ht : t ∈ Icc p R) : 0 < (-profileField a (v t)) 1 ∧ t ∈ Ioo (p-ε) (p+ε) := by
    apply ball
    rw [mem_ball,Real.dist_eq,abs_of_nonneg (sub_nonneg.mpr ht.1)]
    dsimp [R] at ht
    linarith only [ht.2,hd]
  have der t (ht : t ∈ Icc p R) := ode t (inside t ht).2
  have dd t (ht : t ∈ Icc p R) := hasDerivAt_pi.mp (der t ht) (1 : Fin 4)
  have mono := strictMonoOn_of_hasDerivWithinAt_pos (convex_Icc p R)
    (fun t ht => (dd t ht).continuousAt.continuousWithinAt)
    (fun t ht => (dd t (interior_subset ht)).hasDerivWithinAt)
    (fun t ht => (inside t (interior_subset ht)).1)
  refine ⟨R,pr,v,init,fun t ht => (der t ht).hasDerivWithinAt,?_⟩
  intro t ht
  rw [← atTemp,← init]
  exact mono (left_mem_Icc.mpr pr.le) ⟨ht.1.le,ht.2⟩ ht.1

private theorem scale_samples :
    igScale (3/5) ≤ 17/10000 ∧ 9/1000 ≤ igScale (69/100) := by
  have h₁ : expCheck (NonemptyInterval.pure 12) (igInterval 0 170000) 16 8=true := by decide +kernel
  have h₂ : expCheck (NonemptyInterval.pure (69/5)) (igInterval 900000 1100000) 16 8=true := by decide +kernel
  have e₁ := (expCheck_sound h₁ (x := (12:ℚ)) ⟨le_rfl,le_rfl⟩).2
  have e₂ := (expCheck_sound h₂ (x := ((69/5:ℚ):ℝ)) ⟨le_rfl,le_rfl⟩).1
  norm_num [igInterval,igScale] at e₁ e₂ ⊢
  exact ⟨by linarith only [e₁],by linarith only [e₂]⟩

/-- From any old endpoint, the same IVP crosses ignition before any volume marker
on its newly traversed cold interval. Time t measures additional reverse distance. -/
theorem ig_passage_from_endpoint {a : ℝ} (ha : 0<a) {c : CutoffPoint} (hc : c ∈ reverseColdBox)
    {w W : ℝ → ProfilePoint} (ext : ColdMeshExtension a c w W) :
    ∃ p ∈ Ioo (3/5:ℝ) (69/100), ∃ R>p, ∃ U : ℝ → ProfilePoint,
      U 0=W (-(1/10:ℝ)) ∧ solvesOn (fun _ y => -profileField a y) U 0 R ∧
      U p 1=ignitionTemp ∧ 0 < (-profileField a (U p)) 1 ∧
      (∀ t ∈ Ico 0 p, U t 1 < ignitionTemp) ∧ (∀ t ∈ Ioc p R, ignitionTemp < U t 1) ∧
      (∀ t ∈ Icc 0 p, marker < U t 0 ∧ U t 2+U t 3=1) := by
  let x := freshCoordinates (W (-(1/10:ℝ)))
  obtain ⟨u,u₀,ode,good,fin⟩ := ig_auxiliary_path (ig_initial_mem hc ext)
  let b t := igScale t • u t
  let z t := freshChart (b t)
  let H : ℝ := 69/100
  have db t (ht : t ∈ Icc 0 H) : HasDerivWithinAt b (-coldField (b t)) (Icc 0 H) t := ig_unscale (ode t ht)
  have raw t (ht : t ∈ Icc 0 H) :
      HasDerivWithinAt (fun s => b s 1) (igScale t*(20*u t 1+igField t (u t) 1)) (Icc 0 H) t := by
    convert (ig_scale_deriv t).hasDerivWithinAt.mul (hasDerivWithinAt_pi.mp (ode t ht) 1) using 1
    ring
  have mpos t : 0 < igScale t := div_pos (Real.exp_pos _) (by norm_num)
  have pos t (ht : t ∈ Icc 0 H) := mul_pos (mpos t) (good t ht).2.2.1
  have mono := strictMonoOn_of_hasDerivWithinAt_pos (convex_Icc (0:ℝ) H)
    (fun t ht => (raw t ht).continuousWithinAt)
    (fun t ht => (raw t (interior_subset ht)).mono interior_subset)
    (fun t ht => pos t (interior_subset ht))
  have lmem : (3/5:ℝ) ∈ Icc 0 H := by norm_num [H]
  have rmem : H ∈ Icc 0 H := by norm_num [H]
  have ml : b (3/5) 1 < ignitionTemp-freshEnergy := by
    have m := mul_le_mul_of_nonneg_left (good _ lmem).2.1 (mpos (3/5)).le
    change igScale (3/5)*u (3/5) 1 < _
    unfold ignitionTemp freshEnergy
    linarith only [m,scale_samples.1]
  have mr : ignitionTemp-freshEnergy < b H 1 := by
    have m := mul_le_mul_of_nonneg_left fin (mpos (69/100)).le
    change _ < igScale (69/100)*u (69/100) 1
    unfold ignitionTemp freshEnergy
    linarith only [m,scale_samples.2]
  have cover : Icc (3/5:ℝ) H ⊆ Icc 0 H := Icc_subset_Icc_left lmem.1
  obtain ⟨p,hp,hit⟩ := intermediate_value_Icc lmem.2
    ((show ContinuousOn (fun t => b t 1) (Icc 0 H) from fun t ht => (raw t ht).continuousWithinAt).mono cover)
    (show ignitionTemp-freshEnergy ∈ Icc (b (3/5) 1) (b H 1) from ⟨ml.le,mr.le⟩)
  change b p 1=ignitionTemp-freshEnergy at hit
  have hp' : p ∈ Ioo (3/5:ℝ) H := ⟨hp.1.lt_of_ne (fun eq => by rw [eq,hit] at ml; exact ml.false),
    hp.2.lt_of_ne (fun eq => by rw [← eq,hit] at mr; exact mr.false)⟩
  have pc : 0<p := lt_trans (by norm_num) hp'.1
  have pp := cover hp
  have sub : Icc 0 p ⊆ Icc 0 H := Icc_subset_Icc_right hp.2
  have volume t (ht : t ∈ Icc 0 p) : 9/10 < 1+b t 0 := (good t (sub ht)).1
  have cold t (ht : t ∈ Icc 0 p) : freshEnergy+b t 1 ≤ ignitionTemp := by
    have h := mono.monotoneOn (sub ht) pp ht.2
    change b t 1 ≤ b p 1 at h
    linarith only [h,hit]
  have field t (ht : t ∈ Icc 0 p) := freshChart_field a (lt_trans (by norm_num) (volume t ht)) (cold t ht)
  have sol : solvesOn (fun _ y => -profileField a y) z 0 p := by
    intro t ht
    change HasDerivWithinAt _ (-profileField a (freshChart (b t))) _ t
    rw [field t ht]
    apply hasDerivWithinAt_pi.mpr
    have d := hasDerivWithinAt_pi.mp ((db t (sub ht)).mono sub)
    intro i
    fin_cases i
    · exact (d 0).const_add 1
    · exact (d 1).const_add freshEnergy
    · convert (d 2).const_sub 1 using 1
    · exact d 2
  have zv : z p 1=ignitionTemp := by change freshEnergy+b p 1=_; linarith only [hit]
  have slope : 0<(-profileField a (z p)) 1 := by
    have nh := Icc_mem_nhds pc hp'.2
    have eq := ((raw p pp).hasDerivAt nh).unique ((hasDerivWithinAt_pi.mp (db p pp) 1).hasDerivAt nh)
    change 0<(-profileField a (freshChart (b p))) 1
    rw [field p ⟨pc.le,le_rfl⟩]
    exact eq ▸ pos p pp
  obtain ⟨R,hR,v,init,hot,above⟩ := ig_hot_departure ha
    (show 0<z p 0 from lt_trans (by norm_num) (volume p ⟨pc.le,le_rfl⟩)) zv slope p
  obtain ⟨U,ou,left,right⟩ := joinExactSegments pc.le hR.le sol hot init
  have b₀ : b 0=x := by
    simp [b,u₀,igScale,smul_smul,x]
  have plane := (ext.2.2.1 (1/10) ⟨by norm_num [reverseColdTime],le_rfl⟩).2.1
  obtain ⟨q,eq⟩ := (chart_range _).mpr plane
  have anchor : z 0=W (-(1/10:ℝ)) := by
    change freshChart (b 0)=_
    rw [b₀]; dsimp [x]; rw [← eq,freshCoordinates_leftInverse]
  refine ⟨p,hp',R,hR,U,(left ⟨le_rfl,pc.le⟩).trans anchor,ou,?_,?_,?_,?_,?_⟩
  · rwa [left ⟨pc.le,le_rfl⟩]
  · rwa [left ⟨pc.le,le_rfl⟩]
  · intro t ht
    rw [left ⟨ht.1,ht.2.le⟩]
    have h := mono (sub ⟨ht.1,ht.2.le⟩) pp ht.2
    change b t 1 < b p 1 at h
    change freshEnergy+b t 1 < _
    linarith only [h,hit]
  · intro t ht; rw [right ⟨ht.1.le,ht.2⟩]; exact above t ht
  · intro t ht; rw [left ht]
    exact ⟨lt_of_le_of_lt marker_bounds.2 (lt_trans (by norm_num) (volume t ht)),
      (chart_range _).mp ⟨_,rfl⟩⟩

/-- The physical continuation agrees on the entire previously certified half-line. -/
theorem ig_physical_extension {a : ℝ} (ha : 0<a) {c : CutoffPoint} (hc : c ∈ reverseColdBox)
    {w W : ℝ → ProfilePoint} (ext : ColdMeshExtension a c w W) :
    ∃ τ ∈ Ioo (-79/100:ℝ) (-7/10), ∃ L<τ, ∃ V : ℝ → ProfilePoint,
      EqOn V W (Ici (-(1/10:ℝ))) ∧
      (∀ t ∈ Ici L, HasDerivWithinAt V (profileField a (V t)) (Ici L) t) ∧
      V τ 1=ignitionTemp ∧ profileField a (V τ) 1 < 0 ∧
      (∀ t ∈ Ioc τ (-(1/10:ℝ)), V t 1 < ignitionTemp) ∧
      (∀ t ∈ Ico L τ, ignitionTemp < V t 1) ∧
      (∀ t ∈ Icc τ (-(1/10:ℝ)), marker < V t 0 ∧ V t 2+V t 3=1) := by
  obtain ⟨p,hp,R,hR,U,init,ode,hit,slope,cold,hot,vol⟩ := ig_passage_from_endpoint ha hc ext
  let k : ℝ := -(1/10)
  let f t := U (k-t)
  have pos : 0<p := lt_trans (by norm_num) hp.1
  have ord : k-R ≤ k := by linarith only [pos,hR]
  have maps : MapsTo (fun t => k-t) (Icc (k-R) k) (Icc 0 R) := fun _ ht =>
    ⟨sub_nonneg.mpr ht.2,by dsimp; linarith only [ht.1]⟩
  have sol : solvesOn (fun _ => profileField a) f (k-R) k := by
    intro t ht
    have d := (ode _ (maps ht)).scomp t ((hasDerivAt_id t).const_sub k).hasDerivWithinAt maps
    simpa [f,Function.comp_def] using d
  let V t := if t<k then f t else W t
  have left : EqOn V f (Icc (k-R) k) := by
    intro t ht
    rcases ht.2.lt_or_eq with h|rfl
    · exact if_pos h
    · simp [V,f,init,k]
  have right : EqOn V W (Ici k) := fun _ ht => if_neg (not_lt.mpr ht)
  have agrees t (ht : t ∈ Icc (k-R) k) : V t=U (k-t) := left ht
  have atp : V (k-p)=U p := by rw [agrees _ ⟨by linarith only [hR],by linarith only [pos]⟩]; simp
  have transport {S : Set ℝ} (cl : IsClosed S) {u : ℝ → ProfilePoint} (eqn : EqOn V u S)
      (d : ∀ t ∈ S, HasDerivWithinAt u (profileField a (u t)) S t) (t : ℝ) :
      HasDerivWithinAt V (profileField a (V t)) S t := by
    by_cases ht : t ∈ S
    · rw [eqn ht]; exact (d t ht).congr_of_mem (fun _ h => eqn h) ht
    · exact HasFDerivWithinAt.of_not_mem_closure (by rwa [cl.closure_eq])
  refine ⟨k-p,⟨by dsimp [k]; linarith only [hp.2],by dsimp [k]; linarith only [hp.1]⟩,
    k-R,by linarith only [hR],V,right,?_,by rwa [atp],?_,?_,?_,?_⟩
  · intro t _
    rw [← Icc_union_Ici_eq_Ici ord]
    exact (transport isClosed_Icc left sol t).union (transport isClosed_Ici right ext.2.1 t)
  · rw [atp]; change 0 < -(profileField a (U p) 1) at slope; linarith only [slope]
  · intro t ht
    rw [agrees t ⟨by linarith only [ht.1,hR],ht.2⟩]
    exact cold _ ⟨sub_nonneg.mpr ht.2,by linarith only [ht.1]⟩
  · intro t ht
    rw [agrees t ⟨ht.1,by linarith only [ht.2,pos]⟩]
    exact hot _ ⟨by linarith only [ht.2],by linarith only [ht.1]⟩
  · intro t ht
    rw [agrees t ⟨by linarith only [ht.1,hR],ht.2⟩]
    exact vol _ ⟨sub_nonneg.mpr ht.2,by linarith only [ht.1]⟩

/-- The fixed-clock cutoff is one spatial unit to the right of the phase.
Every putative phase in this bracket already meets the two cold-tail tests. -/
theorem ig_cutoff_window {a : ℝ} {c : CutoffPoint} {w W V : ℝ → ProfilePoint}
    (old : ReverseColdCertificate a c w) (ext : ColdMeshExtension a c w W)
    (same : EqOn V W (Ici (-(1/10:ℝ)))) {s : ℝ} (hs : s ∈ Icc (-11/10:ℝ) (-1)) :
    (∀ t ∈ Icc (s+1) 0, V t 1 < ignitionTemp ∧ V t 2+V t 3=1) ∧
    tailEnergy (freshCoordinates (V (s+1))) ≤ (1/2000:ℝ)^2 := by
  have room : -(1/10:ℝ) ≤ s+1 := by linarith only [hs.1]
  have zero : s+1 ≤ 0 := by linarith only [hs.2]
  have box t (ht : t ∈ Icc (s+1) 0) :
      ‖freshCoordinates (V t)‖ ≤ 2/10^7 ∧ V t 2+V t 3=1 := by
    have bound := room.trans ht.1
    rw [same (show t ∈ Ici (-(1/10:ℝ)) from bound)]
    by_cases h : -reverseColdTime ≤ t
    · rw [ext.1 (show t ∈ Ici (-reverseColdTime) from h)]
      have b := old.2.2.1 t ⟨h,ht.2⟩
      exact ⟨b.1.trans (by norm_num),b.2.1⟩
    · have b := ext.2.2.1 (-t) ⟨by linarith only [not_le.mp h],by linarith only [bound]⟩
      simpa only [neg_neg] using And.intro b.1 b.2.1
  constructor
  · intro t ht
    have c := (norm_le_pi_norm (freshCoordinates (V t)) 1).trans (box t ht).1
    change |V t 1-freshEnergy| ≤ _ at c
    exact ⟨by unfold ignitionTemp; unfold freshEnergy at c; linarith only [(abs_le.mp c).2],(box t ht).2⟩
  · let b := freshCoordinates (V (s+1))
    have h := (box (s+1) (left_mem_Icc.mpr zero)).1
    have sq (i : Fin 3) : (b i)^2 ≤ (2/10^7:ℝ)^2 := by
      apply sq_le_sq.mpr
      rw [abs_of_nonneg (by norm_num : (0:ℝ) ≤ 2/10^7)]
      exact (norm_le_pi_norm b i).trans h
    change (b 0)^2+(b 1)^2+(b 2)^2 ≤ _
    linarith only [sq 0,sq 1,sq 2]

/-- No orbit or incoming certificate is assumed for the original two-dimensional label box. -/
theorem ig_label_passage {a : ℝ} (ha : 0<a) {c : CutoffPoint} (hc : c ∈ reverseColdBox) :
    ∃ w W V : ℝ → ProfilePoint, ∃ τ ∈ Ioo (-79/100:ℝ) (-7/10), ∃ L<τ,
      ReverseColdCertificate a c w ∧ ColdMeshExtension a c w W ∧ EqOn V W (Ici (-(1/10:ℝ))) ∧
      (∀ t ∈ Ici L, HasDerivWithinAt V (profileField a (V t)) (Ici L) t) ∧
      V τ 1=ignitionTemp ∧ profileField a (V τ) 1 < 0 ∧
      (∀ t ∈ Ioc τ (-(1/10:ℝ)), V t 1 < ignitionTemp) ∧
      (∀ t ∈ Ico L τ, ignitionTemp < V t 1) ∧
      (∀ t ∈ Icc τ (-(1/10:ℝ)), marker < V t 0 ∧ V t 2+V t 3=1) ∧
      ∀ s ∈ Icc (-11/10:ℝ) (-1), (∀ t ∈ Icc (s+1) 0, V t 1 < ignitionTemp ∧ V t 2+V t 3=1) ∧
        tailEnergy (freshCoordinates (V (s+1))) ≤ (1/2000:ℝ)^2 := by
  obtain ⟨w,old⟩ := reverse_cold_certificate a hc
  obtain ⟨W,ext⟩ := cold_mesh_extend_profile hc old
  obtain ⟨τ,hτ,L,hL,V,same,ode,hit,sign,cold,hot,vol⟩ := ig_physical_extension ha hc ext
  exact ⟨w,W,V,τ,hτ,L,hL,old,ext,same,ode,hit,sign,cold,hot,vol,fun _ hs => ig_cutoff_window old ext same hs⟩

end HopfSpec
