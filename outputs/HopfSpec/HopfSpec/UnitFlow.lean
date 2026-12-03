import HopfSpec.TailBlock

noncomputable section
open Set Metric
open scoped NNReal Topology
namespace HopfSpec

abbrev unitSegment := Icc (0 : ℝ) 1

private def clip (R : ℝ) (x : ProfilePoint) : ProfilePoint := fun i => max (-R) (min R (x i))

private theorem clip_mem {R : ℝ} (hr : 0 ≤ R) (x : ProfilePoint) : clip R x ∈ closedBall 0 R := by
  apply mem_closedBall_zero_iff.mpr
  apply (pi_norm_le_iff_of_nonneg hr).mpr
  intro i
  exact abs_le.mpr ⟨le_max_left _ _,max_le (by linarith) (min_le_left _ _)⟩

private theorem clip_eq {x : ProfilePoint} {R : ℝ} (h : x ∈ closedBall 0 R) : clip R x=x := by
  funext i
  have b := abs_le.mp ((norm_le_pi_norm x i).trans (mem_closedBall_zero_iff.mp h))
  exact (show max (-R) (min R (x i))=x i by rw [min_eq_right b.2,max_eq_right b.1])

private theorem clip_lip (R : ℝ) : LipschitzWith 1 (clip R) := by
  apply LipschitzWith.of_dist_le_mul
  intro x y
  rw [NNReal.coe_one,one_mul,dist_eq_norm,dist_eq_norm]
  apply (pi_norm_le_iff_of_nonneg (norm_nonneg _)).mpr
  intro i
  have h : LipschitzWith 1 (fun s : ℝ => max (-R) (min R s)) :=
    (LipschitzWith.id.const_min R).const_max (-R)
  simpa [clip,dist_eq_norm] using (h.dist_le_mul (x i) (y i)).trans
    (mul_le_mul_of_nonneg_left (dist_le_pi_dist x y i) (by norm_num))

/-- A single solution map on the unit interval. Clipping supplies existence
for every initial value; the small-data conclusion solves the original field. -/
theorem unit_flow {F : ℝ → ProfilePoint → ProfilePoint} {K : ℝ≥0} {R : ℝ} (hr : 0 ≤ R)
    (lip : ∀ t ∈ unitSegment, LipschitzOnWith K (F t) (closedBall 0 R))
    (cont : ∀ x ∈ closedBall 0 R, ContinuousOn (fun t => F t x) unitSegment)
    (zero : ∀ t ∈ unitSegment, F t 0=0) :
    ∃ U : ℝ → ProfilePoint → ProfilePoint, (∀ x, U 0 x=x) ∧
      (∀ t ∈ unitSegment, ∀ x y, ‖U t x-U t y‖ ≤ Real.exp (K*t)*‖x-y‖) ∧
      (∀ t ∈ unitSegment, ∀ x, ‖U t x‖ ≤ Real.exp (K*t)*‖x‖) ∧
      ∀ x, Real.exp K*‖x‖ ≤ R → solvesOn F (fun t => U t x) 0 1 := by
  let G t x := F t (clip R x)
  have gl t (ht : t ∈ unitSegment) : LipschitzWith K (G t) := by
    apply LipschitzWith.of_dist_le_mul
    intro x y
    exact ((lip t ht).dist_le_mul _ (clip_mem hr _) _ (clip_mem hr _)).trans
      (mul_le_mul_of_nonneg_left (by simpa using (clip_lip R).dist_le_mul x y) K.coe_nonneg)
  have zmem : (0 : ProfilePoint) ∈ closedBall 0 R := mem_closedBall_self hr
  have gz t (ht : t ∈ unitSegment) : G t 0=0 := by simp only [G,clip_eq zmem,zero t ht]
  have bd t (ht : t ∈ unitSegment) x : ‖G t x‖ ≤ K*R := by
    have h := (lip t ht).dist_le_mul _ (clip_mem hr x) 0 zmem
    rw [zero t ht,dist_zero_right,dist_zero_right] at h
    exact h.trans (mul_le_mul_of_nonneg_left (mem_closedBall_zero_iff.mp (clip_mem hr x)) K.coe_nonneg)
  have hs (x : ProfilePoint) : ∃ v, v 0=x ∧ solvesOn G v 0 1 := by
    apply IsPicardLindelof.exists_forall_hasDerivWithinAt_Icc_eq
    exact { ht₀ := ⟨le_rfl,zero_le_one⟩, hR := mul_nonneg K.coe_nonneg hr
            lipschitz := fun t ht => (gl t ht).lipschitzOnWith
            cont := fun y _ => cont _ (clip_mem hr y)
            norm_le := fun t ht y _ => bd t ht y
            C_mul_le_R := by simp }
  choose v init sol using hs
  have compare {u w : ℝ → ProfilePoint} (hu : solvesOn G u 0 1) (hw : solvesOn G w 0 1)
      t (ht : t ∈ unitSegment) : ‖u t-w t‖ ≤ Real.exp (K*t)*‖u 0-w 0‖ := by
    have h := dist_le_of_trajectories_ODE_of_mem (s := fun _ => univ)
      (fun s h => (gl s (Ico_subset_Icc_self h)).lipschitzOnWith)
      (fun s h => (hu s h).continuousWithinAt)
      (fun s h => (hu s (Ico_subset_Icc_self h)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem h))
      (fun _ _ => mem_univ _) (fun s h => (hw s h).continuousWithinAt)
      (fun s h => (hw s (Ico_subset_Icc_self h)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem h))
      (fun _ _ => mem_univ _) (le_refl _) t ht
    simpa only [dist_eq_norm,sub_zero,mul_comm] using h
  have zsol : solvesOn G (fun _ => 0) 0 1 := fun t ht => by
    simpa only [gz t ht] using (hasDerivWithinAt_const t unitSegment (0 : ProfilePoint))
  have size t (ht : t ∈ unitSegment) x : ‖v x t‖ ≤ Real.exp (K*t)*‖x‖ := by
    simpa [init] using compare (sol x) zsol t ht
  refine ⟨fun t x => v x t,init,fun t ht x y => ?_,size,?_⟩
  · simpa only [init] using compare (sol x) (sol y) t ht
  · intro x hx t ht
    have e := Real.exp_le_exp.mpr (mul_le_of_le_one_right K.coe_nonneg ht.2)
    have b := (size t ht x).trans ((mul_le_mul_of_nonneg_right e (norm_nonneg _)).trans hx)
    simpa only [G,clip_eq (mem_closedBall_zero_iff.mpr b)] using sol x t ht

/-- Grönwall estimate for a difference satisfying an inhomogeneous inequality. -/
theorem unit_defect {z dz : ℝ → ProfilePoint} {K ε : ℝ} (hK : 1 ≤ K) (he : 0 ≤ ε)
    (hd : ∀ t ∈ unitSegment, HasDerivWithinAt z (dz t) unitSegment t)
    (bd : ∀ t ∈ unitSegment, ‖dz t‖ ≤ K*‖z t‖+ε) {t : ℝ} (ht : t ∈ unitSegment) :
    ‖z t‖ ≤ Real.exp K*(‖z 0‖+ε) := by
  have hk : 0 < K := by linarith
  have h := norm_le_gronwallBound_of_norm_deriv_right_le (fun s hs => (hd s hs).continuousWithinAt)
    (fun s hs => (hd s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
    (le_refl _) (fun s hs => bd s (Ico_subset_Icc_self hs)) t ht
  rw [sub_zero,gronwallBound_of_K_ne_0 hk.ne'] at h
  have e := Real.exp_le_exp.mpr (mul_le_of_le_one_right hk.le ht.2)
  have a := mul_le_mul_of_nonneg_left e (norm_nonneg (z 0))
  have b := mul_le_mul_of_nonneg_left (show Real.exp (K*t)-1 ≤ Real.exp K by linarith only [e])
    (div_nonneg he hk.le)
  have c := mul_le_mul_of_nonneg_right (div_le_self he hK) (Real.exp_pos K).le
  nlinarith only [h,a,b,c]

end HopfSpec
