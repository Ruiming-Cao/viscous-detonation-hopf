import HopfSpec.UnitVariation

noncomputable section
open Set Metric Filter
open scoped Topology NNReal
namespace HopfSpec.ParamQuarter

private abbrev Aug := ℝ × ProfilePoint
private abbrev I := Icc (0 : ℝ) (1/4)
open private clip clip_mem clip_eq clip_lip from HopfSpec.UnitFlow

private def clipAug (R : ℝ) (z : Aug) : Aug := (max (-R) (min R z.1),clip R z.2)

private theorem clipAug_mem {R : ℝ} (hR : 0≤R) (z : Aug) : clipAug R z ∈ closedBall 0 R := by
  apply mem_closedBall_zero_iff.mpr
  change max |max (-R) (min R z.1)| ‖clip R z.2‖ ≤ R
  exact max_le (abs_le.mpr ⟨le_max_left _ _,max_le (by linarith) (min_le_left _ _)⟩)
    (mem_closedBall_zero_iff.mp (clip_mem hR z.2))

private theorem clipAug_eq {R : ℝ} {z : Aug} (hz : ‖z‖≤R) : clipAug R z=z := by
  have h : max |z.1| ‖z.2‖≤R := hz
  have b := abs_le.mp ((le_max_left _ _).trans h)
  apply Prod.ext
  · exact (show max (-R) (min R z.1)=z.1 by rw [min_eq_right b.2,max_eq_right b.1])
  · exact clip_eq (mem_closedBall_zero_iff.mpr ((le_max_right _ _).trans h))

private theorem clipAug_lip (R : ℝ) : LipschitzWith 1 (clipAug R) := by
  apply LipschitzWith.of_dist_le_mul
  intro x y
  simp only [NNReal.coe_one,one_mul]
  have u : LipschitzWith 1 (fun s : ℝ => max (-R) (min R s)) :=
    (LipschitzWith.id.const_min R).const_max (-R)
  apply max_le
  · exact (by simpa using u.dist_le_mul x.1 y.1 : dist (clipAug R x).1 (clipAug R y).1 ≤ dist x.1 y.1).trans (le_max_left _ _)
  · exact (by simpa using (clip_lip R).dist_le_mul x.2 y.2 : dist (clipAug R x).2 (clipAug R y).2 ≤ dist x.2 y.2).trans (le_max_right _ _)

/-- Augmented counterpart of `HopfSpec.unit_linear_flow_bound` on a physical quarter.
The continuous family of operators needs no externally supplied norm certificate. -/
theorem fundamental (A : ℝ → (ℝ × ProfilePoint) →L[ℝ] (ℝ × ProfilePoint))
    (ct : ContinuousOn A (Icc 0 (1/4))) :
    ∃ V : ℝ → (ℝ × ProfilePoint) →L[ℝ] (ℝ × ProfilePoint), V 0=ContinuousLinearMap.id ℝ _ ∧
      ∀ h, solvesOn (fun t z => A t z) (fun t => V t h) 0 (1/4) := by
  classical
  obtain ⟨k,hk⟩ := (isCompact_Icc : IsCompact I).exists_bound_of_continuousOn ct
  let K := Real.toNNReal k
  have bd t (ht : t∈I) : ‖A t‖ ≤ K := (hk t ht).trans (Real.le_coe_toNNReal _)
  have lip t (ht : t∈I) : LipschitzWith K (A t) :=
    (A t).lipschitz.weaken (NNReal.coe_le_coe.mp (bd t ht))
  have ex (h : Aug) : ∃ u, u 0=h ∧ solvesOn (fun t y => A t y) u 0 (1/4) := by
    let R := Real.exp K*‖h‖
    have hr : 0≤R := mul_nonneg (Real.exp_pos _).le (norm_nonneg _)
    let G (t : ℝ) (x : Aug) := A t (clipAug R x)
    have gl t (ht : t∈I) : LipschitzWith K (G t) := by
      simpa only [mul_one] using (lip t ht).comp (clipAug_lip R)
    have gz t : G t 0=0 := by
      simp only [G,clipAug_eq (by simpa only [norm_zero] using hr : ‖(0:Aug)‖≤R),map_zero]
    have exG : ∃ u, u 0=h ∧ solvesOn G u 0 (1/4) := by
      apply IsPicardLindelof.exists_forall_hasDerivWithinAt_Icc_eq
      exact { ht₀ := ⟨le_rfl,by norm_num⟩, hR := mul_nonneg K.coe_nonneg hr
              lipschitz := fun t ht => (gl t ht).lipschitzOnWith
              cont := fun x _ => ct.clm_apply continuousOn_const
              norm_le := fun t ht x _ => ((A t).le_opNorm _).trans
                (mul_le_mul (bd t ht) (mem_closedBall_zero_iff.mp (clipAug_mem hr x))
                  (norm_nonneg _) K.coe_nonneg)
              C_mul_le_R := by norm_num; nlinarith only [mul_nonneg K.coe_nonneg hr] }
    obtain ⟨u,ini,du⟩ := exG
    have zero : solvesOn G (fun _ => 0) 0 (1/4) := fun t _ => by
      simpa only [gz t] using hasDerivWithinAt_const t I (0:Aug)
    refine ⟨u,ini,fun t ht => ?_⟩
    have hbound := dist_le_of_trajectories_ODE_of_mem (s:=fun _ => univ)
      (fun s hs => (gl s (Ico_subset_Icc_self hs)).lipschitzOnWith)
      (fun s hs => (du s hs).continuousWithinAt)
      (fun s hs => (du s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
      (fun _ _ => mem_univ _) (fun s hs => (zero s hs).continuousWithinAt)
      (fun s hs => (zero s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
      (fun _ _ => mem_univ _) (le_refl _) t ht
    have hb : ‖u t‖ ≤ Real.exp (K*t)*‖h‖ := by simpa [ini,mul_comm] using hbound
    have within : ‖u t‖ ≤ R := hb.trans (mul_le_mul_of_nonneg_right (Real.exp_le_exp.mpr
      (mul_le_of_le_one_right K.coe_nonneg (by linarith only [ht.2] : t≤1))) (norm_nonneg _))
    simpa only [G,clipAug_eq within] using du t ht
  choose u init sol using ex
  have uniq {x y : ℝ → Aug} (dx : solvesOn (fun t v => A t v) x 0 (1/4))
      (dy : solvesOn (fun t v => A t v) y 0 (1/4)) (ini : x 0=y 0) : EqOn x y I :=
    ODE_solution_unique_of_mem_Icc_right (s := fun _ => univ)
      (fun t ht => (lip t (Ico_subset_Icc_self ht)).lipschitzOnWith)
      (fun t ht => (dx t ht).continuousWithinAt)
      (fun t ht => (dx t (Ico_subset_Icc_self ht)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem ht))
      (fun _ _ => mem_univ _) (fun t ht => (dy t ht).continuousWithinAt)
      (fun t ht => (dy t (Ico_subset_Icc_self ht)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem ht))
      (fun _ _ => mem_univ _) ini
  let v (t : ℝ) (ht : t ∈ I) : Aug →L[ℝ] Aug :=
    LinearMap.toContinuousLinearMap (𝕜 := ℝ) {
      toFun := fun h => u h t
      map_add' := fun h k => uniq (sol (h+k))
        (show solvesOn _ (fun s => u h s+u k s) 0 (1/4) from fun s hs => by
          simpa only [map_add] using (sol h s hs).add (sol k s hs)) (by simp [init]) ht
      map_smul' := fun c h => uniq (sol (c • h))
        (show solvesOn _ (fun s => c • u h s) 0 (1/4) from fun s hs => by
          simpa only [map_smul] using (sol h s hs).const_smul c) (by simp [init]) ht }
  let V t := if ht : t ∈ I then v t ht else 0
  have ev {t} (ht : t ∈ I) h : V t h=u h t := by simp only [V,dif_pos ht]; rfl
  refine ⟨V,?_,?_⟩
  · apply ContinuousLinearMap.ext
    intro h
    rw [ev (left_mem_Icc.mpr (by norm_num)),init]; rfl
  · intro h t ht
    change HasDerivWithinAt (fun s => V s h) (A t (V t h)) I t
    rw [ev ht]
    exact (sol h t ht).congr_of_mem (fun s hs => ev hs h) ht

end HopfSpec.ParamQuarter
