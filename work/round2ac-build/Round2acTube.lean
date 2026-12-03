import Round2zJoint
import HopfSpec.UnitFlow
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.ContMDiff.NormedSpace
import Mathlib.Topology.MetricSpace.Thickening

noncomputable section
open Filter Set Metric
open scoped Topology ContDiff Manifold NNReal
namespace HopfSpec.ParamTube
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

theorem smooth_extension [FiniteDimensional ℝ E] {F : E → E} {S O : Set E}
    (hc : IsCompact S) (ho : IsOpen O) (hs : S ⊆ O)
    (smooth : ∀ x ∈ O, ContDiffAt ℝ ∞ F x) :
    ∃ G : E → E, ContDiff ℝ ∞ G ∧ HasCompactSupport G ∧ G =ᶠ[𝓝ˢ S] F := by
  obtain ⟨L,hL,si,lo⟩ := exists_compact_between hc ho hs
  obtain ⟨φ,one,zero,_⟩ := exists_smooth_one_nhds_of_subset_interior 𝓘(ℝ,E) hc.isClosed si
  let G (p : E) := φ p • F p
  have off {p} (hp : p ∉ L) : G p = 0 := by simp [G,zero p hp]
  refine ⟨G,contDiff_iff_contDiffAt.mpr (fun p => ?_),?_,?_⟩
  · by_cases hp : p ∈ L
    · exact φ.contMDiff.contDiff.contDiffAt.smul (smooth p (lo hp))
    · apply (contDiffAt_const (c := (0:E))).congr_of_eventuallyEq
      filter_upwards [hL.isClosed.isOpen_compl.mem_nhds hp] with x hx using off hx
  · apply hL.of_isClosed_subset (isClosed_tsupport G)
    apply closure_minimal _ hL.isClosed
    intro x hx
    exact by_contra (fun h => hx (off h))
  · filter_upwards [one] with x hx
    simp [G,hx]

theorem compare {G : E → E} {K : ℝ≥0} (lip : LipschitzWith K G)
    {u v : ℝ → E} {T : ℝ} (hu : solvesOn (fun _ => G) u 0 T)
    (hv : solvesOn (fun _ => G) v 0 T) {t : ℝ} (ht : t ∈ Icc 0 T) :
    dist (u t) (v t) ≤ dist (u 0) (v 0) * Real.exp (K*t) := by
  have h := dist_le_of_trajectories_ODE_of_mem (v := fun _ => G) (s := fun _ => univ)
    (fun _ _ => lip.lipschitzOnWith)
    (fun s hs => (hu s hs).continuousWithinAt)
    (fun s hs => (hu s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
    (fun _ _ => mem_univ _) (fun s hs => (hv s hs).continuousWithinAt)
    (fun s hs => (hv s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
    (fun _ _ => mem_univ _) (le_refl _) t ht
  simpa only [sub_zero] using h

variable [CompleteSpace E]

theorem bounded_flow {G : E → E} {K : ℝ≥0} (lip : LipschitzWith K G)
    {C T : ℝ} (bound : ∀ x, ‖G x‖ ≤ C) (hT : 0≤T) :
    ∃ U : ℝ → E → E, (∀ x, U 0 x=x) ∧
      (∀ x, solvesOn (fun _ => G) (fun t => U t x) 0 T) ∧
      ∀ x y t, t ∈ Icc 0 T → dist (U t x) (U t y) ≤ dist x y * Real.exp (K*t) := by
  have sol (x : E) : ∃ u : ℝ → E, u 0=x ∧ solvesOn (fun _ => G) u 0 T := by
    apply IsPicardLindelof.exists_forall_hasDerivWithinAt_Icc_eq
    exact { ht₀ := ⟨le_rfl,hT⟩, hR := mul_nonneg ((norm_nonneg _).trans (bound x)) hT
            lipschitz := fun _ _ => lip.lipschitzOnWith
            cont := fun _ _ => continuousOn_const
            norm_le := fun _ _ y _ => bound y
            C_mul_le_R := by simp [max_eq_left hT] }
  choose w initial solves using sol
  exact ⟨fun t x => w x t,initial,solves,fun x y t ht =>
    by simpa only [initial] using compare lip (solves x) (solves y) ht⟩

/-- An entire finite orbit segment and all sufficiently nearby initial values share a
smooth bounded vector field which agrees with the original one on an open tube. -/
theorem local_flow [FiniteDimensional ℝ E] {F : E → E} {O : Set E}
    (ho : IsOpen O) (smooth : ∀ x ∈ O, ContDiffAt ℝ ∞ F x) {u : ℝ → E} {T : ℝ}
    (hT : 0≤T) (hu : solvesOn (fun _ => F) u 0 T) (mem : ∀ t ∈ Icc 0 T, u t ∈ O) :
    ∃ (G : E → E) (K : ℝ≥0) (U : ℝ → E → E) (V : Set E) (r : ℝ),
      ContDiff ℝ ∞ G ∧ HasCompactSupport G ∧ LipschitzWith K G ∧ IsOpen V ∧ V ⊆ O ∧
      EqOn G F V ∧ 0<r ∧ (∀ x, U 0 x=x) ∧
      (∀ x, solvesOn (fun _ => G) (fun t => U t x) 0 T) ∧
      (∀ x y t, t ∈ Icc 0 T → dist (U t x) (U t y) ≤ dist x y * Real.exp (K*t)) ∧
      (∀ t ∈ Icc 0 T, U t (u 0)=u t) ∧
      (∀ x ∈ ball (u 0) r, (∀ t ∈ Icc 0 T, U t x ∈ V) ∧
        solvesOn (fun _ => F) (fun t => U t x) 0 T) := by
  let S := u '' Icc 0 T
  have hc : IsCompact S := isCompact_Icc.image_of_continuousOn (fun t ht => (hu t ht).continuousWithinAt)
  have so : S ⊆ O := by rintro _ ⟨t,ht,rfl⟩; exact mem t ht
  obtain ⟨G,hg,comp,ag⟩ := smooth_extension hc ho so smooth
  let V := O ∩ interior {p | G p = F p}
  have ov : IsOpen V := ho.inter isOpen_interior
  have sv : S ⊆ V := subset_inter so (subset_interior_iff_mem_nhdsSet.mpr ag)
  have eqv : EqOn G F V := fun _ hx => (interior_subset (s := {p | G p = F p}) hx.2)
  have um {t} (ht : t ∈ Icc 0 T) : u t ∈ S := ⟨t,ht,rfl⟩
  have sol : solvesOn (fun _ => G) u 0 T := fun t ht => by
    simpa only [eqv (sv (um ht))] using hu t ht
  obtain ⟨K,kl⟩ := ContDiff.lipschitzWith_of_hasCompactSupport comp hg (by simp)
  obtain ⟨C,bc⟩ := comp.exists_bound_of_continuous hg.continuous
  obtain ⟨U,ini,ode,gr⟩ := bounded_flow kl bc hT
  have same (t) (ht : t ∈ Icc 0 T) : U t (u 0)=u t := by
    have h := compare kl (ode (u 0)) sol ht
    simpa only [ini,dist_self,zero_mul,dist_le_zero] using h
  obtain ⟨δ,dp,small⟩ := hc.exists_cthickening_subset_open ov sv
  refine ⟨G,K,U,V,δ / Real.exp (K*T),hg,comp,kl,ov,inter_subset_left,eqv,
    div_pos dp (Real.exp_pos _),ini,ode,gr,same,?_⟩
  intro x hx
  have near (t) (ht : t ∈ Icc 0 T) : U t x ∈ V := by
    apply small
    apply closedBall_subset_cthickening (um ht) δ
    rw [mem_closedBall,← same t ht]
    apply (gr x (u 0) t ht).trans
    have e := Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left ht.2 K.coe_nonneg)
    exact (mul_le_mul_of_nonneg_left e dist_nonneg).trans
      ((lt_div_iff₀ (Real.exp_pos _)).mp (mem_ball.mp hx)).le
  exact ⟨near,fun t ht => by simpa only [eqv (near t ht)] using ode x t ht⟩

#print axioms local_flow
#print axioms smooth_extension
#print axioms bounded_flow
end HopfSpec.ParamTube

