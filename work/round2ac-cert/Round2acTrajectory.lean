import Round2qPhysical
import Round2zJoint

noncomputable section
open Set Metric Filter
open scoped Topology NNReal ContDiff
namespace HopfSpec.ParamQuarter
open VolumeFlow

def field (a : ℝ) (x : ProfilePoint) := profileField a (burntPoint+x)

theorem field_smooth {a : ℝ} (ha : 0<a) {x : ProfilePoint} (hx : positive x) :
    ContDiffAt ℝ ∞ (field a) x :=
  (ig_profile_smooth ha hx).comp x (contDiffAt_const.add contDiffAt_id)

/-- Parameter version of VolumeFlow.physical_unique, on the compact box containing both paths. -/
theorem physical_unique {a : ℝ} (ha : 0<a) {H : ℝ} (hH : 0≤H) {u v : ℝ → ProfilePoint}
    (du : solvesOn (fun _=>(field a)) u 0 H) (dv : solvesOn (fun _=>(field a)) v 0 H)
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
  have sm z (hz : z∈B) : ContDiffAt ℝ ∞ (field a) z := by
    have h := hot (hl 0)
    have e := hz.1 (0:Fin 4)
    apply field_smooth ha
    unfold VolumeFlow.positive MovingChart.volume at *
    change l 0 0 ≤ z 0 at e
    linarith only [h,e]
  have cd : ContinuousOn (fderiv ℝ (field a)) B := fun z hz =>
    ((sm z hz).fderiv_right (m:=1) (WithTop.coe_le_coe.mpr le_top)).continuousAt.continuousWithinAt
  obtain ⟨L,hL⟩ := isCompact_Icc.exists_bound_of_continuousOn cd
  have convex : Convex ℝ B := convex_Icc _ _
  have lip := convex.lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
    (fun z hz => ((sm z hz).differentiableAt (by simp)).hasFDerivAt.hasFDerivWithinAt)
    (fun z hz => NNReal.coe_le_coe.mp ((hL z hz).trans (Real.le_coe_toNNReal L)))
  have right {w : ℝ → ProfilePoint} (dd : solvesOn (fun _=>(field a)) w 0 H)
      (t : ℝ) (ht : t∈Ico 0 H) :
      HasDerivWithinAt w ((field a) (w t)) (Ici t) t := by
    have q := Ico_subset_Icc_self ht
    exact (dd t q).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem ht)
  exact ODE_solution_unique_of_mem_Icc_right (v:=fun _ => (field a)) (s:=fun _ => B)
    (fun _ _ => lip) cu (right du) (fun _ ht => cover (uk (Ico_subset_Icc_self ht)))
    cv (right dv) (fun _ ht => cover (vk (Ico_subset_Icc_self ht))) start

def Valid (a : ℝ) (x : ProfilePoint) (u : ℝ → ProfilePoint) : Prop :=
  u 0=x ∧ solvesOn (fun _ => (field a)) u 0 (1/4) ∧
    ∀ t∈Icc 0 (1/4), positive (u t)

open Classical in
def trajectory (a t : ℝ) (x : ProfilePoint) : ProfilePoint :=
  if h : ∃ u, Valid a x u then h.choose t else x

theorem trajectory_of_solution {a : ℝ} (ha : 0<a) {x : ProfilePoint} {u : ℝ → ProfilePoint}
    (hu : Valid a x u) {t : ℝ} (ht : t∈Icc 0 (1/4)) : trajectory a t x=u t := by
  have h : ∃ u, Valid a x u := ⟨u,hu⟩
  simp only [trajectory,dif_pos h]
  obtain ⟨ini,du,au⟩ := h.choose_spec
  exact physical_unique ha (by norm_num) du hu.2.1 au hu.2.2 (ini.trans hu.1.symm) ht

theorem trajectory_valid {a : ℝ} (ha : 0<a) {x : ProfilePoint} (h : ∃ u, Valid a x u) :
    Valid a x (fun t => trajectory a t x) := by
  obtain ⟨u,hu⟩ := h
  have eqt := fun t (ht : t∈Icc (0:ℝ) (1/4)) => trajectory_of_solution ha hu ht
  refine ⟨(eqt 0 (by constructor <;> norm_num)).trans hu.1,?_,?_⟩
  · intro t ht
    dsimp only
    rw [eqt t ht]
    exact (hu.2.1 t ht).congr_of_mem eqt ht
  · intro t ht
    dsimp only
    rw [eqt t ht]
    exact hu.2.2 t ht

/-- The base and parameter-aware definitions select the same quarter flow at the base parameter. -/
theorem base_eq (x : ProfilePoint) {t : ℝ} (ht : t∈Icc 0 (1/4)) :
    trajectory leftParam t x = VolumeFlow.trajectory t x := by
  by_cases h : ∃ u, Valid leftParam x u
  · obtain ⟨u,hu⟩ := h
    exact (trajectory_of_solution (by norm_num [leftParam]) hu ht).trans
      (VolumeFlow.trajectory_of_solution (show VolumeFlow.Valid x u from hu) ht).symm
  · simp only [trajectory,VolumeFlow.trajectory,dif_neg h,
      dif_neg (show ¬∃ u, VolumeFlow.Valid x u from h)]

end HopfSpec.ParamQuarter
