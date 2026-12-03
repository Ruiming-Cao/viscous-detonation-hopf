import HopfSpec.FreshTail
import HopfSpec.TailContinuation

noncomputable section
open Set Filter Metric
open scoped Topology ContDiff
namespace HopfSpec

private theorem cold_smooth : ContDiff ℝ 1 coldField := by
  have c (r : ℝ) : ContDiff ℝ 1 (fun _ : TailCoord => r) := contDiff_const
  have x (i : Fin 3) : ContDiff ℝ 1 (fun b : TailCoord => b i) := contDiff_apply ℝ ℝ i
  have v := (c 1).add (x 0)
  apply contDiff_pi.mpr
  intro i
  fin_cases i
  · exact ((((v.sub (c _)).mul (x 0)).add ((c gammaG).mul (x 1))).neg).div_const diffusivity
  · exact (v.mul (((((x 0).pow 2).div_const 2).sub (x 1)).sub ((c _).mul (x 0)))).div_const diffusivity
  · exact (((v.pow 2).neg).mul (x 2)).div_const diffusivity

private theorem cold_halfline {b : TailCoord} (hb : tailEnergy b ≤ (1/2000:ℝ)^2) :
    ∃ u : ℝ → TailCoord, u 0=b ∧ ∀ t ∈ Ici (0:ℝ),
      HasDerivWithinAt u (coldField (u t)) (Ici 0) t ∧ tailEnergy (u t) ≤ (1/2000:ℝ)^2 := by
  let D := closedBall (0 : TailCoord) (1/1000)
  have compact : IsCompact D := isCompact_closedBall _ _
  obtain ⟨B,hB⟩ := compact.exists_bound_of_continuousOn cold_smooth.continuous.continuousOn
  obtain ⟨L,hL⟩ := compact.exists_bound_of_continuousOn
    (cold_smooth.continuous_fderiv (by norm_num)).continuousOn
  have lip : LipschitzOnWith (Real.toNNReal L) coldField D :=
    tubeLipschitz_of_jacobian (fun x _ => (cold_smooth.differentiable (by norm_num) x).hasFDerivAt.hasFDerivWithinAt) hL
  let C := max B 0+1
  have hC : 0 < C := by dsimp [C]; linarith only [le_max_right B 0]
  let h := (1/2000:ℝ)/C
  have hh : 0 < h := div_pos (by norm_num) hC
  let A := {x : TailCoord | tailEnergy x ≤ (1/2000:ℝ)^2}
  have small {x : TailCoord} (hx : x ∈ A) : ‖x‖ ≤ 1/2000 :=
    norm_le_of_tailEnergy (by norm_num) hx
  have hsub : A ⊆ D := fun x hx => mem_closedBall_zero_iff.mpr
    ((small hx).trans (by norm_num : (1/2000:ℝ) ≤ 1/1000))
  apply continue_invariant_steps (A := A) (B := D) hh hsub lip _ hb
  intro s x hx
  have sub : closedBall x (1/2000) ⊆ D := by
    intro y hy
    apply mem_closedBall_zero_iff.mpr
    have hdist : dist y x ≤ 1/2000 := hy
    have hnorm := (dist_triangle y x 0)
    rw [dist_zero_right,dist_zero_right] at hnorm
    linarith only [hnorm,hdist,small hx]
  let v : PicardLindelof TailCoord := {
    toFun := fun _ => coldField, tMin := s, tMax := s+h, t₀ := ⟨s,le_rfl,by linarith⟩,
    x₀ := x, C := ⟨C,hC.le⟩, R := ⟨1/2000,by norm_num⟩, L := Real.toNNReal L,
    isPicardLindelof := {
      ht₀ := ⟨le_rfl,by linarith⟩, hR := by norm_num,
      lipschitz := fun _ _ => lip.mono sub, cont := fun _ _ => continuousOn_const,
      norm_le := fun _ _ y hy => (hB y (sub hy)).trans (by dsimp [C]; linarith only [le_max_left B 0]),
      C_mul_le_R := by
        change C * max ((s+h)-s) (s-s) ≤ 1/2000
        rw [add_sub_cancel_left,sub_self,max_eq_left hh.le]
        exact le_of_eq (by dsimp [h]; field_simp; ring) } }
  obtain ⟨u,h₀,hu,hm⟩ := picard_in_ball v
  change u s = x at h₀
  change solvesOn (fun _ => coldField) u s (s+h) at hu
  have hball t (ht : t ∈ Icc s (s+h)) : ‖u t‖ ≤ 1/1000 :=
    mem_closedBall_zero_iff.mp (sub (hm t ht))
  refine ⟨u,h₀,hu,?_⟩
  intro t ht
  have hweight := cold_weighted_antitone (convex_Icc s (s+h)) hu hball
    (left_mem_Icc.mpr (by linarith)) ht ht.1
  change Real.exp (20*t)*tailEnergy (u t) ≤ Real.exp (20*s)*tailEnergy (u s) at hweight
  rw [h₀] at hweight
  have hn : 0 ≤ tailEnergy (u t) := by unfold tailEnergy; positivity
  have hcmp := mul_le_mul_of_nonneg_right (Real.exp_le_exp.mpr
    (mul_le_mul_of_nonneg_left ht.1 (show (0:ℝ) ≤ 20 by norm_num))) hn
  exact ((mul_le_mul_left (Real.exp_pos _)).mp (hcmp.trans hweight)).trans hx

private theorem chart_deriv {u : ℝ → TailCoord} {D : Set ℝ} {t : ℝ}
    (hu : HasDerivWithinAt u (coldField (u t)) D t) (a : ℝ)
    (hv : 0 < 1+u t 0) (hc : freshEnergy+u t 1 ≤ ignitionTemp) :
    HasDerivWithinAt (fun s => freshChart (u s)) (profileField a (freshChart (u t))) D t := by
  rw [freshChart_field a hv hc]
  have h := hasDerivWithinAt_pi.mp hu
  apply hasDerivWithinAt_pi.mpr
  intro i
  fin_cases i
  · exact (h 0).const_add 1
  · exact (h 1).const_add freshEnergy
  · exact (h 2).const_sub 1
  · exact h 2

/-- All three chart parameters are free in a fixed ball. The same constants
work for every activation parameter since the entire trajectory stays cold. -/
theorem fresh_stable_tail (a : ℝ) {b : TailCoord} (hb : tailEnergy b ≤ (1/2000:ℝ)^2) :
    ∃ w : ℝ → ProfilePoint, w 0 = freshChart b ∧ ∀ t ∈ Ici (0:ℝ),
      HasDerivWithinAt w (profileField a (w t)) (Ici 0) t ∧
      w t 2+w t 3 = 1 ∧ w t 1 ≤ ignitionTemp ∧
      dist (w t) freshPoint ≤ Real.sqrt (tailEnergy b)*Real.exp (-10*t) := by
  obtain ⟨u,h₀,hu⟩ := cold_halfline hb
  have small t ht := norm_le_of_tailEnergy (by norm_num : (0:ℝ) ≤ 1/2000) (hu t ht).2
  have ant := cold_weighted_antitone (convex_Ici (0:ℝ)) (fun t ht => (hu t ht).1)
    (fun t ht => (small t ht).trans (by norm_num))
  refine ⟨fun t => freshChart (u t),congrArg freshChart h₀,?_⟩
  intro t ht
  have co := (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ) ≤ 1/2000)).mp (small t ht)
  have hc : freshEnergy+u t 1 ≤ ignitionTemp := by
    unfold freshEnergy ignitionTemp
    linarith only [(abs_le.mp (co 1)).2]
  have hv : 0 < 1+u t 0 := by linarith only [(abs_le.mp (co 0)).1]
  refine ⟨chart_deriv (hu t ht).1 a hv hc,(chart_range _).mp ⟨_,rfl⟩,hc,?_⟩
  have h := ant (left_mem_Ici) ht ht
  simp only [h₀,mul_zero,Real.exp_zero,one_mul] at h
  let r := Real.sqrt (tailEnergy b)*Real.exp (-10*t)
  have hr : 0 ≤ r := mul_nonneg (Real.sqrt_nonneg _) (Real.exp_pos _).le
  have he : (Real.exp (-10*t))^2 = (Real.exp (20*t))⁻¹ := by
    rw [pow_two,← Real.exp_add,← Real.exp_neg]
    congr 1
    ring
  have hr₂ : tailEnergy (u t) ≤ r^2 := by
    dsimp only [r]
    rw [mul_pow,Real.sq_sqrt (show 0 ≤ tailEnergy b by unfold tailEnergy; positivity),he,← div_eq_mul_inv]
    exact (le_div_iff₀ (Real.exp_pos _)).mpr (by simpa [mul_comm] using h)
  have hcoord := (pi_norm_le_iff_of_nonneg hr).mp (norm_le_of_tailEnergy hr hr₂)
  change dist (freshChart (u t)) freshPoint ≤ r
  rw [dist_pi_le_iff hr]
  intro i
  fin_cases i
  · simpa [freshChart,freshPoint,Real.dist_eq] using hcoord 0
  · simpa [freshChart,freshPoint,Real.dist_eq] using hcoord 1
  · simpa [freshChart,freshPoint,Real.dist_eq] using hcoord 2
  · simpa [freshChart,freshPoint,Real.dist_eq] using hcoord 2

/-- Necessity of the affine boundary condition for any cold tail converging
to this particular fresh state. The time origin may be chosen at the cutoff. -/
theorem fresh_section_necessary {a : ℝ} {w : ℝ → ProfilePoint}
    (hw : ∀ t ∈ Ici (0:ℝ), HasDerivWithinAt w (profileField a (w t)) (Ici 0) t)
    (hc : ∀ t ∈ Ici (0:ℝ), w t 1 ≤ ignitionTemp)
    (hend : Tendsto w atTop (𝓝 freshPoint)) :
    ∀ t ∈ Ici (0:ℝ), w t 2+w t 3 = 1 := by
  let Z := fun t => w t 2+w t 3
  have hd (t) (ht : t ∈ Ici (0:ℝ)) : HasDerivWithinAt Z 0 (Ici 0) t := by
    have h := hasDerivWithinAt_pi.mp (hw t ht)
    convert (h 2).add (h 3) using 1
    have hi : internal (liftProfilePoint (w t)) = w t 1 := by
      change _ = w t 1
      simp [internal,liftProfilePoint]
    have hz : consumption a (liftProfilePoint (w t)) = 0 := by
      simp [consumption,hi,ignition,if_neg (not_lt.mpr (hc t ht))]
    change 0 = (w t 0)^2*w t 3/diffusivity +
      (consumption a (liftProfilePoint (w t)) - (w t 0)^2*w t 3/diffusivity)
    rw [hz]
    ring
  have he (t) (ht : t ∈ Ici (0:ℝ)) : Z t = Z 0 := by
    have h := (convex_Ici (0:ℝ)).norm_image_sub_le_of_norm_hasDerivWithin_le hd
      (C := (0:ℝ)) (by simp) (left_mem_Ici (a := (0:ℝ))) ht
    exact sub_eq_zero.mp (norm_le_zero_iff.mp (by simpa using h))
  have hlim : Tendsto Z atTop (𝓝 (1:ℝ)) := by
    simpa [Z,freshPoint] using ((tendsto_pi_nhds.mp hend 2).add (tendsto_pi_nhds.mp hend 3))
  have hconst : Tendsto Z atTop (𝓝 (Z 0)) :=
    tendsto_const_nhds.congr' ((eventually_ge_atTop (0:ℝ)).mono (fun t ht => (he t ht).symm))
  exact fun t ht => (he t ht).trans (tendsto_nhds_unique hconst hlim)

def freshCoordinates (w : ProfilePoint) : TailCoord := ![w 0-1,w 1-freshEnergy,w 3]

theorem freshChart_smooth : ContDiff ℝ ∞ freshChart ∧ ContDiff ℝ ∞ freshCoordinates := by
  constructor
  · apply contDiff_pi.mpr
    intro i
    fin_cases i
    · exact contDiff_const.add (contDiff_apply ℝ ℝ 0)
    · exact contDiff_const.add (contDiff_apply ℝ ℝ 1)
    · exact contDiff_const.sub (contDiff_apply ℝ ℝ 2)
    · exact contDiff_apply ℝ ℝ 2
  · apply contDiff_pi.mpr
    intro i
    fin_cases i
    · exact (contDiff_apply ℝ ℝ 0).sub contDiff_const
    · exact (contDiff_apply ℝ ℝ 1).sub contDiff_const
    · exact contDiff_apply ℝ ℝ 3

theorem freshCoordinates_leftInverse : Function.LeftInverse freshCoordinates freshChart := by
  intro b
  funext i
  fin_cases i <;> simp [freshCoordinates,freshChart]

/-- Local stable set with a cold forward orbit, characterized in both
directions for all initial points in the stated chart neighborhood. -/
theorem fresh_stable_set_iff (a : ℝ) (p : ProfilePoint)
    (hsmall : tailEnergy (freshCoordinates p) ≤ (1/2000:ℝ)^2) :
    (∃ w : ℝ → ProfilePoint, w 0=p ∧ Tendsto w atTop (𝓝 freshPoint) ∧
      ∀ t ∈ Ici (0:ℝ), HasDerivWithinAt w (profileField a (w t)) (Ici 0) t ∧
        w t 1 ≤ ignitionTemp) ↔ p 2+p 3=1 := by
  constructor
  · rintro ⟨w,h₀,hend,hw⟩
    rw [← h₀]
    exact fresh_section_necessary (fun t ht => (hw t ht).1) (fun t ht => (hw t ht).2)
      hend 0 left_mem_Ici
  · intro hp
    obtain ⟨b,rfl⟩ := (chart_range p).mpr hp
    rw [freshCoordinates_leftInverse b] at hsmall
    obtain ⟨w,h₀,hw⟩ := fresh_stable_tail a hsmall
    refine ⟨w,h₀,?_,fun t ht => ⟨(hw t ht).1,(hw t ht).2.2.1⟩⟩
    apply tendsto_iff_dist_tendsto_zero.mpr
    apply squeeze_zero' (Eventually.of_forall fun _ => dist_nonneg)
      ((eventually_ge_atTop (0:ℝ)).mono fun t ht => (hw t ht).2.2.2)
    have h := Real.tendsto_exp_neg_atTop_nhds_zero.comp
      ((tendsto_const_mul_atTop_of_pos (by norm_num : (0:ℝ) < 10)).mpr tendsto_id)
    simpa [Function.comp_def,neg_mul] using h.const_mul (Real.sqrt (tailEnergy b))

end HopfSpec
