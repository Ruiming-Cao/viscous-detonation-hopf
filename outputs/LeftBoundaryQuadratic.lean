import LeftSection
import HopfSpec.ReverseGrowth

noncomputable section
open Set Metric
namespace HopfSpec.LeftFrame

/-- Test the true cutoff with a physical stable left eigenfunctional of the
equilibrium Jacobian. The parameter norm is in the original modal labels. -/
theorem left_boundary_quadratic {b X} (fr : Frame b X) {p : CutoffPoint} (hp : p∈U)
    (L : ProfilePoint →L[ℝ] ℝ) {sigma : ℝ} (stable : sigma≤ -1)
    (eigen : ∀ v, L (baseMatrix v)=sigma*L v) :
    |L (trace b X p)| ≤ ‖L‖ * 3100 * (200*‖p‖)^2 := by
  let S := b.chart burntScale_pos.ne'
  have constants := burnt_chart_constants (burnt_block_bounds base_mem fr.1.1)
  have pn : ‖p‖<2/10^23 := mem_ball_zero_iff.mp hp
  have fits : 2*‖p‖≤burntRadius := by unfold burntRadius; linarith only [pn]
  have chart : BurntChartAt leftParam b burntScale_pos burntRadius := by
    apply burnt_chart_of_residual_bound
    apply LipschitzOnWith.of_dist_le_mul
    intro x hx y hy
    apply ((burnt_residual_certificate base_mem fr.1.1).dist_le_mul _ hx _ hy).trans
    apply mul_le_mul_of_nonneg_right _ dist_nonneg
    rw [Real.coe_toNNReal _ (by linarith only [constants.1])]
    change (1/8000:ℝ) ≤ b.decay/4; linarith only [constants.1]
  obtain ⟨w,d0,d2,hw,dec⟩ := chart.2 p fits
  have free_head : free b (w 0-burntPoint)=p := by
    funext i; fin_cases i
    · exact d0
    · exact d2
  have tr := trapped_trace fr hp hw free_head 0 le_rfl
  have id0 : S.symm (w 0-burntPoint)=X 0 p := by simpa [burntCoords,S] using tr
  let u (t : ℝ) := w (-t)-burntPoint
  let R (v : ProfilePoint) := baseField v-baseMatrix v
  let B := 200*‖p‖
  have small : B≤1/100 := by dsimp [B]; linarith only [pn]
  have Bpos : 0≤B := by dsimp [B]; positivity
  have size (t : ℝ) (ht : 0≤t) : ‖u t‖≤B := by
    change dist (w (-t)) burntPoint ≤ _
    have factor := Real.exp_le_one_iff.mpr (neg_nonpos.mpr (mul_nonneg (by linarith only [constants.1] : 0≤b.decay) ht))
    have est := (dec (-t) (neg_nonpos.mpr ht)).2
    rw [mul_neg] at est
    exact est.trans ((mul_le_of_le_one_right (by positivity) factor).trans
      (mul_le_mul_of_nonneg_right (by linarith only [constants.2.2.1] : 2*‖S.toContinuousLinearMap‖≤200) (norm_nonneg p)))
  have du (t : ℝ) (ht : 0≤t) : HasDerivWithinAt u (-baseField (u t)) (Ici 0) t := by
    have maps : MapsTo (fun s : ℝ => -s) (Ici 0) (Iic 0) := by
      intro s hs
      change 0 ≤ s at hs
      change -s ≤ 0
      exact neg_nonpos.mpr hs
    have dr := (((hw (-t) (neg_nonpos.mpr ht)).1.scomp t
      (hasDerivAt_neg t).hasDerivWithinAt maps).sub_const burntPoint)
    simpa [u,baseField,Function.comp_def] using dr
  let f (s : ℝ) := -L (R (u (max s 0)))
  have cm : Continuous (fun s : ℝ => max s 0) := continuous_id.max continuous_const
  have cR : ContinuousOn (fun t => R (u t)) (Ici 0) :=
    (base_remainder_lip Bpos small).continuousOn.comp (fun t ht => (du t ht).continuousWithinAt)
      (fun t ht => mem_closedBall_zero_iff.mpr (size t ht))
  have cf : Continuous f :=
    (L.continuous.comp (cR.comp_continuous cm (fun s => le_max_right s 0))).neg
  let M := ‖L‖*3100*B^2
  have force (s : ℝ) (_ : 0≤s) : |f s|≤M := by
    simp only [f,abs_neg]
    have us := size (max s 0) (le_max_right s 0)
    exact (L.le_opNorm _).trans ((mul_le_mul_of_nonneg_left ((field_quadratic_at us small).trans
      (mul_le_mul_of_nonneg_left us (mul_nonneg (by norm_num) Bpos))) (norm_nonneg L)).trans_eq (by dsimp [M]; ring))
  have hd (s : ℝ) (hs : 0≤s) : HasDerivWithinAt (fun t => L (u t)) ((-sigma)*L (u s)+f s) (Ici 0) s := by
    convert L.hasFDerivAt.comp_hasDerivWithinAt s (du s hs) using 1
    simp [f,R,max_eq_left hs,eigen]
    ring
  have bound (s : ℝ) (hs : 0≤s) : |L (u s)|≤‖L‖*B :=
    (L.le_opNorm _).trans (mul_le_mul_of_nonneg_left (size s hs) (norm_nonneg L))
  have hn : -sigma≠0 := by linarith
  have ie := perronScalar_unique (p:=0) hn cf force hd bound
    (fun h => False.elim (by linarith only [stable,h])) 0 le_rfl
  have eb := perronScalar_bound (p:=0) hn cf force (t:=0) le_rfl
  rw [←ie] at eb
  have tr0 : u 0=trace b X p := by
    change w (-(0:ℝ))-burntPoint=S (X 0 p); rw [neg_zero,←id0,S.apply_symm_apply]
  rw [tr0,abs_zero,zero_add,abs_of_pos (by linarith only [stable] : 0 < -sigma)] at eb
  exact eb.trans (div_le_self (by dsimp [M]; positivity) (by linarith only [stable]))

#print axioms left_boundary_quadratic
end HopfSpec.LeftFrame
