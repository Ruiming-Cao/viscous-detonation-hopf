import Round2hPhysicalMatching
import HopfSpec.IgnitionPassage

noncomputable section
open Set Metric Filter
open scoped Topology NNReal ContDiff
namespace HopfSpec.VolumeFlow
open MovingChart
open private quarterTime unitTime rescale in PhysicalFlow.open_derivative

def positive (z : ProfilePoint) := 0 < volume z

theorem field_smooth {z : ProfilePoint} (hz : positive z) : ContDiffAt ℝ ∞ baseField z :=
  (ig_profile_smooth (a:=leftParam) (by norm_num [leftParam]) (show 0<(burntPoint+z) 0 from hz)).comp z
    (contDiffAt_const.add contDiffAt_id)

abbrev scaledField := PhysicalFlow.scaledField

theorem scaled_smooth {z : ProfilePoint} (hz : positive z) :
    ContDiffAt ℝ ∞ scaledField z := (field_smooth hz).const_smul (1/4:ℝ)

theorem physical_unique {H : ℝ} (hH : 0≤H) {u v : ℝ → ProfilePoint}
    (du : solvesOn (fun _=>baseField) u 0 H) (dv : solvesOn (fun _=>baseField) v 0 H)
    (au : ∀ t∈Icc 0 H, positive (u t)) (av : ∀ t∈Icc 0 H, positive (v t))
    (start : u 0=v 0) : EqOn u v (Icc 0 H) := by
  let I := Icc 0 H
  let K := u '' I ∪ v '' I
  have cu : ContinuousOn u I := fun t ht => (du t ht).continuousWithinAt
  have cv : ContinuousOn v I := fun t ht => (dv t ht).continuousWithinAt
  have ck : IsCompact K := (isCompact_Icc.image_of_continuousOn cu).union
    (isCompact_Icc.image_of_continuousOn cv)
  have uk {t} (ht : t∈I) : u t∈K := Or.inl ⟨t,ht,rfl⟩
  have vk {t} (ht : t∈I) : v t∈K := Or.inr ⟨t,ht,rfl⟩
  have nonempty : K.Nonempty := ⟨_,uk (left_mem_Icc.mpr hH)⟩
  have hot {z} (hz : z∈K) : positive z := by
    rcases hz with ⟨s,hs,rfl⟩|⟨s,hs,rfl⟩
    · exact au s hs
    · exact av s hs
  have cc (i : Fin 4) := (continuous_apply i (π:=fun _ => ℝ)).continuousOn (s:=K)
  choose l hl lm using fun i => ck.exists_isMinOn nonempty (cc i)
  choose r _ rm using fun i => ck.exists_isMaxOn nonempty (cc i)
  let B := Icc (fun i => l i i) (fun i => r i i)
  have cover {z} (hz : z∈K) : z∈B := ⟨fun i => lm i hz,fun i => rm i hz⟩
  have sm z (hz : z∈B) : ContDiffAt ℝ ∞ baseField z := by
    have h := hot (hl 0)
    have e := hz.1 (0:Fin 4)
    apply field_smooth
    unfold positive MovingChart.volume at *
    change l 0 0 ≤ z 0 at e
    linarith only [h,e]
  have cd : ContinuousOn (fderiv ℝ baseField) B := fun z hz =>
    ((sm z hz).fderiv_right (m:=1) (WithTop.coe_le_coe.mpr le_top)).continuousAt.continuousWithinAt
  obtain ⟨L,hL⟩ := isCompact_Icc.exists_bound_of_continuousOn cd
  have convex : Convex ℝ B := convex_Icc _ _
  have lip := convex.lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
    (fun z hz => ((sm z hz).differentiableAt (by simp)).hasFDerivAt.hasFDerivWithinAt)
    (fun z hz => NNReal.coe_le_coe.mp ((hL z hz).trans (Real.le_coe_toNNReal L)))
  have right {w : ℝ → ProfilePoint} (dd : solvesOn (fun _=>baseField) w 0 H)
      (t : ℝ) (ht : t∈Ico 0 H) :
      HasDerivWithinAt w (baseField (w t)) (Ici t) t := by
    have q := Ico_subset_Icc_self ht
    exact (dd t q).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem ht)
  exact ODE_solution_unique_of_mem_Icc_right (v:=fun _ => baseField) (s:=fun _ => B)
    (fun _ _ => lip) cu (right du) (fun _ ht => cover (uk (Ico_subset_Icc_self ht)))
    cv (right dv) (fun _ ht => cover (vk (Ico_subset_Icc_self ht))) start

def Valid (x : ProfilePoint) (u : ℝ → ProfilePoint) : Prop :=
  u 0=x ∧ solvesOn (fun _ => baseField) u 0 (1/4) ∧
    ∀ t∈Icc 0 (1/4), positive (u t)

open Classical in
def trajectory (t : ℝ) (x : ProfilePoint) : ProfilePoint :=
  if h : ∃ u, Valid x u then h.choose t else x

theorem trajectory_of_solution {x : ProfilePoint} {u : ℝ → ProfilePoint}
    (hu : Valid x u) {t : ℝ} (ht : t∈Icc 0 (1/4)) : trajectory t x=u t := by
  have h : ∃ u, Valid x u := ⟨u,hu⟩
  simp only [trajectory,dif_pos h]
  obtain ⟨ini,du,au⟩ := h.choose_spec
  exact physical_unique (by norm_num) du hu.2.1 au hu.2.2 (ini.trans hu.1.symm) ht

theorem trajectory_valid {x : ProfilePoint} (h : ∃ u, Valid x u) :
    Valid x (fun t => trajectory t x) := by
  obtain ⟨u,hu⟩ := h
  have eqt := fun t (ht : t∈Icc (0:ℝ) (1/4)) => trajectory_of_solution hu ht
  refine ⟨(eqt 0 (by constructor <;> norm_num)).trans hu.1,?_,?_⟩
  · intro t ht
    dsimp only
    rw [eqt t ht]
    exact (hu.2.1 t ht).congr_of_mem eqt ht
  · intro t ht
    dsimp only
    rw [eqt t ht]
    exact hu.2.2 t ht

theorem regular_tube {c : ℝ → ProfilePoint} (cc : ContinuousOn c unitSegment)
    (ac : ∀ t∈unitSegment, positive (c t)) :
    ∃ (S : Set ProfilePoint) (K H : ℝ≥0) (R : ℝ), 1≤(K:ℝ) ∧ 0<R ∧ Convex ℝ S ∧
      (∀ z∈S, positive z) ∧
      (∀ z∈S, DifferentiableAt ℝ scaledField z) ∧
      (∀ z∈S, ‖fderiv ℝ scaledField z‖≤K) ∧
      LipschitzOnWith H (fderiv ℝ scaledField) S ∧
      ∀ t∈unitSegment, ∀ h : ProfilePoint, ‖h‖≤R → c t+h∈S := by
  let P := c '' unitSegment
  have compact : IsCompact P := isCompact_Icc.image_of_continuousOn cc
  have nonempty : P.Nonempty := ⟨c 0,0,left_mem_Icc.mpr zero_le_one,rfl⟩
  have hot {z} (hz : z∈P) : positive z := by
    obtain ⟨t,ht,rfl⟩ := hz
    exact ac t ht
  have ce (i : Fin 4) := (continuous_apply i (π:=fun _ => ℝ)).continuousOn (s:=P)
  choose l hl lm using fun i => compact.exists_isMinOn nonempty (ce i)
  choose r _ rm using fun i => compact.exists_isMaxOn nonempty (ce i)
  let R := volume (l 0) / 2
  have hr : 0<R := by dsimp only [R]; exact div_pos (hot (hl 0)) (by norm_num)
  let S := Icc (fun i => l i i-R) (fun i => r i i+R)
  have hs {z} (hz : z∈S) : positive z := by
    have lo := hz.1
    have hv := hot (hl 0)
    have ev : l 0 0-R≤z 0 := lo 0
    dsimp only [R,positive,volume] at *
    linarith only [hv,ev]
  have sm z (hz : z∈S) := scaled_smooth (hs hz)
  have sm1 z (hz : z∈S) : ContDiffAt ℝ 2 (fderiv ℝ scaledField) z :=
    (sm z hz).fderiv_right (m:=2) (WithTop.coe_le_coe.mpr le_top)
  have sm2 z (hz : z∈S) : ContDiffAt ℝ 1 (fderiv ℝ (fderiv ℝ scaledField)) z :=
    (sm1 z hz).fderiv_right (m:=1) (by norm_num)
  have compactS : IsCompact S := isCompact_Icc
  obtain ⟨k,hk⟩ := compactS.exists_bound_of_continuousOn
    (show ContinuousOn (fderiv ℝ scaledField) S from fun z hz => (sm1 z hz).continuousAt.continuousWithinAt)
  obtain ⟨a,ha⟩ := compactS.exists_bound_of_continuousOn (f := fderiv ℝ (fderiv ℝ scaledField))
    (show ContinuousOn (fderiv ℝ (fderiv ℝ scaledField)) S from
      fun z hz => (sm2 z hz).continuousAt.continuousWithinAt)
  let K : ℝ≥0 := max 1 k.toNNReal
  have k1 : (1:ℝ)≤K := by exact_mod_cast (le_max_left (1:ℝ≥0) k.toNNReal)
  have k2 : k≤(K:ℝ) := (Real.le_coe_toNNReal k).trans (NNReal.coe_le_coe.mpr (le_max_right ..))
  have cv : Convex ℝ S := convex_Icc _ _
  refine ⟨S,K,a.toNNReal,R,k1,hr,cv,fun _ hz => hs hz,
    fun z hz => (sm z hz).differentiableAt (by simp),fun z hz => (hk z hz).trans k2,
    cv.lipschitzOnWith_of_nnnorm_fderiv_le (fun z hz => (sm1 z hz).differentiableAt (by norm_num))
      (fun z hz => NNReal.coe_le_coe.mp ((ha z hz).trans (Real.le_coe_toNNReal _))),?_⟩
  intro t ht w hw
  have hp : c t∈P := ⟨t,ht,rfl⟩
  have wh i : |w i|≤R := (norm_le_pi_norm w i).trans hw
  constructor
  · intro i
    have lz : l i i≤c t i := lm i hp
    change l i i-R≤c t i+w i
    linarith only [lz,(abs_le.mp (wh i)).1]
  · intro i
    have rz : c t i≤r i i := rm i hp
    change c t i+w i≤r i i+R
    linarith only [rz,(abs_le.mp (wh i)).2]

/-- Every physical quarter that stays in the open positive-volume domain has a
whole neighborhood of genuine solutions. The same canonical time map has an ambient
Fréchet derivative, given by the first variational equation on the closed quarter. -/
theorem open_derivative {x : ProfilePoint} (ex : ∃ u, Valid x u) :
    (∀ᶠ y in 𝓝 x, Valid y (fun t => trajectory t y)) ∧
    ∃ V : ℝ → StateOperator, V 0=ContinuousLinearMap.id ℝ ProfilePoint ∧
      (∀ t∈Icc 0 (1/4), HasFDerivAt (trajectory t) (V t) x) ∧
      ∀ h, solvesOn (fun t v => fderiv ℝ baseField (trajectory t x) v) (fun t => V t h) 0 (1/4) := by
  let c s := trajectory ((1/4)*s) x
  have val := trajectory_valid ex
  have dc : solvesOn (fun _ => scaledField) c 0 1 := by
    intro s hs
    have d := (val.2.1 _ (quarterTime hs)).scomp s ((hasDerivAt_id s).const_mul (1/4)).hasDerivWithinAt
      (fun _ h => quarterTime h)
    simpa only [c,Function.comp_def,id_eq,mul_one] using d
  have ac s (hs : s∈unitSegment) := val.2.2 _ (quarterTime hs)
  have cc : ContinuousOn c unitSegment := fun s hs => (dc s hs).continuousWithinAt
  obtain ⟨S,K,H,R,kr,hr,cv,hot,df,bd,lip,tube⟩ := regular_tube cc ac
  obtain ⟨U,V,ini,sz,sol,v0,der,dv⟩ := PhysicalFlow.moving_differential kr hr cv df bd lip cc tube
  let p (y : ProfilePoint) (t : ℝ) := c (4*t)+U (4*t) (y-x)
  have small : ∀ᶠ y : ProfilePoint in 𝓝 x, Real.exp K*‖y-x‖<R := by
    exact (show Continuous (fun y : ProfilePoint => Real.exp K*‖y-x‖) by fun_prop).continuousAt
      (Iio_mem_nhds (by simpa using hr : Real.exp K*‖x-x‖<R))
  have valid y (hy : Real.exp K*‖y-x‖<R) : Valid y (p y) := by
    refine ⟨?_,?_,fun t ht => hot _ (tube _ (unitTime ht) _ ((sz _ (unitTime ht) _).trans hy.le))⟩
    · simp [p,c,ini,val.1]
    · intro t ht
      apply rescale (u:=fun s => c s+U s (y-x)) (du:=fun s => baseField (c s+U s (y-x))) _ ht
      intro s hs
      have d := (dc s hs).add (sol (y-x) hy.le s hs)
      simpa only [add_sub_cancel,add_sub_cancel_left,add_sub_cancel_right] using d
  refine ⟨small.mono (fun y hy => trajectory_valid ⟨_,valid y hy⟩),fun t => V (4*t),
    by simpa using v0,?_,?_⟩
  · intro t ht
    have e : trajectory t =ᶠ[𝓝 x] (fun y => p y t) :=
      small.mono (fun y hy => trajectory_of_solution (valid y hy) ht)
    have shift := (hasFDerivAt_id (𝕜:=ℝ) x).sub_const x
    have d := (show HasFDerivAt (U (4*t)) (V (4*t)) (x-x) by simpa using der _ (unitTime ht)).comp (f := fun y => y-x) x shift
    apply HasFDerivAt.congr_of_eventuallyEq _ e
    simpa only [p,Function.comp_def,id_eq,ContinuousLinearMap.comp_id] using (d.const_add (c (4*t)))
  · intro h t ht
    have e : trajectory t x=c (4*t) := by simp [c,← mul_assoc]
    change HasDerivWithinAt (fun t => V (4*t) h) (fderiv ℝ baseField (trajectory t x) (V (4*t) h)) _ t
    rw [e]
    apply rescale (u:=fun s => V s h) (du:=fun s => fderiv ℝ baseField (c s) (V s h)) _ ht
    intro s hs
    have a := ac s hs
    have sm := field_smooth a
    have d : DifferentiableAt ℝ baseField (c s) := sm.differentiableAt (by norm_num)
    have ee : fderiv ℝ scaledField (c s) = (1/4:ℝ) • fderiv ℝ baseField (c s) := fderiv_const_smul d _
    have de := dv h s hs
    dsimp only at de
    rw [ee] at de
    exact de


/-- On each prior hot entrance the new map is the same physical endpoint.
The identity holds on a neighborhood of the initial point, including boundary points. -/
theorem agrees_hot {x : ProfilePoint} (h : ∃ u, PhysicalFlow.Valid x u)
    {t : ℝ} (ht : t∈Icc 0 (1/4)) : trajectory t =ᶠ[𝓝 x] PhysicalFlow.trajectory t := by
  filter_upwards [(PhysicalFlow.open_derivative h).1] with y hy
  exact trajectory_of_solution ⟨hy.1,hy.2.1,fun s hs => (hy.2.2 s hs).1⟩ ht

#print axioms physical_unique
#print axioms open_derivative
#print axioms agrees_hot
end HopfSpec.VolumeFlow
