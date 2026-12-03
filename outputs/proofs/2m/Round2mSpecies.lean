import HopfSpec.FirstBlockField
import Round2mMatching

noncomputable section
namespace HopfSpec.MixedReport
open Set

/-- On any finite exact segment, the fresh matching equation bounds fuel
strictly below one everywhere, including portions where the reaction vanishes. -/
theorem species_of_fresh_plane {a T : ℝ} (ha : 0 ≤ a) {w : ℝ → ProfilePoint}
    (ode : solvesOn (fun _ => profileField a) w 0 T)
    (hv : ∀ s ∈ Icc (0:ℝ) T, 0 < w s 0)
    (iz : 0 < w 0 2) (ij : 0 < w 0 3)
    (plane : w T 2 + w T 3 = 1) :
    ∀ t ∈ Icc (0:ℝ) T, 0 < w t 2 ∧ w t 2 < 1 ∧ 0 < w t 3 := by
  have contW : ContinuousOn w (Icc (0:ℝ) T) := fun s hs => (ode s hs).continuousWithinAt
  have contC : ContinuousOn (fun s => (w s 0)^2 / diffusivity) (Icc (0:ℝ) T) :=
    (((continuous_apply _).comp_continuousOn contW).pow 2).div_const _
  obtain ⟨L,bound⟩ := (isCompact_Icc.image_of_continuousOn contC).bddAbove
  have boundC s (hs : s ∈ Icc (0:ℝ) T) : (w s 0)^2 / diffusivity ≤ L := bound ⟨s,hs,rfl⟩
  have nonnegK (s : ℝ) : 0 ≤ rate a * ignition a (w s 1) := by
    apply mul_nonneg (rate_pos ha).le
    unfold ignition; split <;> positivity
  let Z (s : ℝ) := w s 2
  let J (s : ℝ) := Real.exp (L*s)*w s 3
  have cw : ContinuousOn w (Icc (0:ℝ) T) := fun s hs => (ode s hs).continuousWithinAt
  have cz : ContinuousOn Z (Icc (0:ℝ) T) := (continuous_apply _).comp_continuousOn cw
  have cj : ContinuousOn J (Icc (0:ℝ) T) :=
    (show Continuous (fun s : ℝ => Real.exp (L*s)) by fun_prop).continuousOn.mul
      ((continuous_apply _).comp_continuousOn cw)
  have mon {b : ℝ} (hb : b ∈ Icc (0:ℝ) T)
      (pos : ∀ s ∈ Ioo 0 b, 0 < Z s ∧ 0 < J s) : Z 0 ≤ Z b ∧ J 0 ≤ J b := by
    have hm : Icc (0:ℝ) b ⊆ Icc 0 T := Icc_subset_Icc_right hb.2
    have parts s (hs : s ∈ Ioo 0 b) :
        ∃ dz dj : ℝ, HasDerivAt Z dz s ∧ 0 ≤ dz ∧ HasDerivAt J dj s ∧ 0 ≤ dj := by
      have si : s ∈ Ioo (0:ℝ) T := ⟨hs.1,hs.2.trans_le hb.2⟩
      have d := hasDerivAt_pi.mp ((ode s (Ioo_subset_Icc_self si)).hasDerivAt (Icc_mem_nhds si.1 si.2))
      have fv := profileField_eq_components a (hv s (Ioo_subset_Icc_self si)).ne'
      let c := (w s 0)^2/diffusivity
      let k := rate a*ignition a (w s 1)
      have cc : 0 ≤ c := div_nonneg (sq_nonneg _) (by norm_num [diffusivity])
      have cu : c ≤ L := boundC s (Ioo_subset_Icc_self si)
      have kc : 0 ≤ k := nonnegK s
      have wj : 0 < w s 3 := pos_of_mul_pos_right (pos s hs).2 (Real.exp_pos _).le
      have dz := d 2
      have dj := d 3
      dsimp only at dz dj
      rw [fv] at dz dj
      change HasDerivAt Z ((w s 0)^2*w s 3/diffusivity) s at dz
      change HasDerivAt (fun x => w x 3) (k*Z s-(w s 0)^2*w s 3/diffusivity) s at dj
      have eq : (w s 0)^2*w s 3/diffusivity=c*w s 3 := by unfold c; ring
      rw [eq] at dz dj
      have ex := (((hasDerivAt_id s).const_mul L).exp).mul dj
      refine ⟨_,_,dz,mul_nonneg cc wj.le,ex,?_⟩
      dsimp only [id_eq]
      nlinarith only [mul_nonneg (Real.exp_pos (L*s)).le (mul_nonneg kc (pos s hs).1.le),
        mul_nonneg (Real.exp_pos (L*s)).le (mul_nonneg (sub_nonneg.mpr cu) wj.le)]
    have monot {f : ℝ → ℝ} (cf : ContinuousOn f (Icc 0 b))
        (df : ∀ s ∈ Ioo 0 b, ∃ d, HasDerivAt f d s ∧ 0 ≤ d) : f 0 ≤ f b := by
      apply monotoneOn_of_deriv_nonneg (convex_Icc _ _) cf _ _ (left_mem_Icc.mpr hb.1) (right_mem_Icc.mpr hb.1) hb.1
      · intro s hs; rw [interior_Icc] at hs
        obtain ⟨d,dd,_⟩ := df s hs; exact dd.differentiableAt.differentiableWithinAt
      · intro s hs; rw [interior_Icc] at hs
        obtain ⟨d,dd,hd⟩ := df s hs; rwa [dd.deriv]
    exact ⟨monot (cz.mono hm) (fun s hs => by obtain ⟨d,_,hd,hn,_⟩ := parts s hs; exact ⟨d,hd,hn⟩),
      monot (cj.mono hm) (fun s hs => by obtain ⟨_,d,_,_,hd,hn⟩ := parts s hs; exact ⟨d,hd,hn⟩)⟩
  let bad := {s : ℝ | s ∈ Icc (0:ℝ) T ∧ min (Z s) (J s) ≤ 0}
  have good : ∀ s ∈ Icc (0:ℝ) T, 0 < Z s ∧ 0 < J s := by
    by_contra! hbad
    obtain ⟨s,hs,hf⟩ := hbad
    have badmem : s ∈ bad := ⟨hs,le_of_not_gt (fun h => not_lt_of_ge (hf (lt_min_iff.mp h).1) (lt_min_iff.mp h).2)⟩
    have cm : ContinuousOn (fun s => min (Z s) (J s)) (Icc 0 T) :=
      continuous_min.comp_continuousOn (cz.prodMk cj)
    have closed : IsClosed bad := isClosed_Icc.isClosed_le cm continuousOn_const
    have compact : IsCompact bad := isCompact_Icc.of_isClosed_subset closed (fun s hs => hs.1)
    obtain ⟨b,hb,hmin⟩ := compact.exists_isLeast ⟨s,badmem⟩
    have z0 : 0 < Z 0 := iz
    have j0 : 0 < J 0 := by simpa [J] using ij
    have both := mon hb.1 (fun y hy => lt_min_iff.mp (lt_of_not_ge (fun hybad =>
      (not_le_of_gt hy.2) (hmin ⟨⟨hy.1.le,hy.2.le.trans hb.1.2⟩,hybad⟩))))
    exact (not_lt_of_ge hb.2) (lt_min (z0.trans_le both.1) (j0.trans_le both.2))
  have positive s (hs : s ∈ Icc (0:ℝ) T) : 0 < w s 2 ∧ 0 < w s 3 :=
    ⟨(good s hs).1,pos_of_mul_pos_right (good s hs).2 (Real.exp_pos _).le⟩
  let S (s : ℝ) := w s 2 + w s 3
  have cs : ContinuousOn S (Icc 0 T) :=
    ((continuous_apply _).comp_continuousOn cw).add ((continuous_apply _).comp_continuousOn cw)
  have derivS (s : ℝ) (hs : s ∈ Ioo 0 T) :
      HasDerivAt S (rate a * ignition a (w s 1) * w s 2) s := by
    have idx := hasDerivAt_pi.mp ((ode s (Ioo_subset_Icc_self hs)).hasDerivAt (Icc_mem_nhds hs.1 hs.2))
    have h := (idx 2).add (idx 3)
    dsimp only at h
    rw [profileField_eq_components a (hv s (Ioo_subset_Icc_self hs)).ne'] at h
    convert h using 1
    dsimp
    ring
  have mono : MonotoneOn S (Icc 0 T) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc _ _) cs
    · intro s hs; rw [interior_Icc] at hs
      exact (derivS s hs).differentiableAt.differentiableWithinAt
    · intro s hs; rw [interior_Icc] at hs
      rw [(derivS s hs).deriv]
      exact mul_nonneg (nonnegK s) (positive s (Ioo_subset_Icc_self hs)).1.le
  intro t ht
  have bound := mono ht (right_mem_Icc.mpr (ht.1.trans ht.2)) ht.2
  change w t 2 + w t 3 ≤ w T 2 + w T 3 at bound
  have pos := positive t ht
  exact ⟨pos.1,by linarith only [bound,plane,pos.2],pos.2⟩

#print axioms species_of_fresh_plane

open FrozenMatching
open private pair den in LeftArcNodes.corrected

/-- Both species components start positive throughout the archived left node box. -/
theorem first_node_species {z : RowArray} (hz : z ∈ Metric.closedBall 0 1) :
    0 < nodes z 0 2 ∧ 0 < nodes z 0 3 := by
  let c (j : Fin 4) : ℚ := ((pair 0).2 j : ℚ) / (den : ℚ)
  have tab : nodeWeight 0 < c 2 ∧ nodeWeight 0 < c 3 := by decide +kernel
  have h : ‖z‖ ≤ 1 := by simpa only [Metric.mem_closedBall,dist_zero_right] using hz
  have cen : TransitionMatching.archivedCenters 0 = LeftArcNodes.corrected 0 :=
    TransitionMatching.archived_old 0
  have positive (j : Fin 4) (hj : nodeWeight 0 < c j) : 0 < nodes z 0 j := by
    have b := (abs_le.mp ((norm_le_pi_norm z (nodeRow 0 j)).trans h)).1
    have v := mul_le_mul_of_nonneg_left b ((Rat.cast_pos (K:=ℝ)).mpr (nodeWeight_pos 0)).le
    have low := (Rat.cast_lt (K:=ℝ)).mpr hj
    have eqn : nodes z 0 j = (c j : ℝ) + (nodeWeight 0 : ℝ)*z (nodeRow 0 j) := by
      simp only [nodes,Pi.add_apply,cen,displacement,c,Rat.cast_div,Rat.cast_intCast]
      rfl
    rw [eqn]
    linarith only [v,low]
  exact ⟨positive 2 tab.1,positive 3 tab.2⟩

#print axioms first_node_species
end HopfSpec.MixedReport
