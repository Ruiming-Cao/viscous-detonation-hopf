import LeftBoundaryQuadratic
import QuadraticField

noncomputable section
open Set Metric
namespace HopfSpec.LeftFrame

def physicalPath (b : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint) (p : CutoffPoint)
    (t : ℝ) : ProfilePoint := (b.chart burntScale_pos.ne') (X t p)

/-- The centered physical trajectory of the given frame, in reversed spatial time. -/
theorem physicalPath_spec {b X} (fr : Frame b X) {p : CutoffPoint} (hp : p∈U) :
    ∀ t≥0, ‖physicalPath b X p t‖ ≤ 200*‖p‖ ∧
      HasDerivWithinAt (physicalPath b X p) (-baseField (physicalPath b X p t)) (Ici 0) t := by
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
  have paths (s : ℝ) (hs : 0≤s) : physicalPath b X p s=u s := by
    have eq := trapped_trace fr hp hw free_head s hs
    change S (X s p) = w (-s)-burntPoint
    change S.symm (w (-s)-burntPoint)=X s p at eq
    rw [←eq,S.apply_symm_apply]
  intro t ht
  refine ⟨(paths t ht) ▸ size t ht, ?_⟩
  rw [paths t ht]
  exact (du t ht).congr_of_mem (fun s hs => paths s hs) ht

/-- Scalar boundedness on the half-line discards the growing homogeneous mode.
The forcing needs to be bounded only on the actual trajectory. -/
theorem left_boundary_perron {b X} (fr : Frame b X) {p : CutoffPoint} (hp : p∈U)
    (L : ProfilePoint →L[ℝ] ℝ) {sigma M : ℝ} (stable : sigma<0)
    (force : ∀ t≥0, |L (baseField (physicalPath b X p t))-sigma*L (physicalPath b X p t)| ≤ M) :
    |L (trace b X p)| ≤ M/(-sigma) := by
  let u := physicalPath b X p
  let B := 200*‖p‖
  have spec := physicalPath_spec fr hp
  have small : B≤1/100 := by
    have pn : ‖p‖<2/10^23 := mem_ball_zero_iff.mp hp
    dsimp [B]; linarith
  have Bpos : 0≤B := by dsimp [B]; positivity
  have cu : ContinuousOn u (Ici 0) := fun t ht => (spec t ht).2.continuousWithinAt
  let R (v : ProfilePoint) := baseField v-baseMatrix v
  have cR : ContinuousOn (fun t => R (u t)) (Ici 0) :=
    (base_remainder_lip Bpos small).continuousOn.comp cu
      (fun t ht => mem_closedBall_zero_iff.mpr (spec t ht).1)
  have cF : ContinuousOn (fun t => baseField (u t)) (Ici 0) := by
    simpa [R] using cR.add (baseMatrix.continuous.comp_continuousOn cu)
  let g t := sigma*L (u t)-L (baseField (u t))
  let f (s : ℝ) := g (max s 0)
  have cg : ContinuousOn g (Ici 0) :=
    (continuousOn_const.mul (L.continuous.comp_continuousOn cu)).sub
      (L.continuous.comp_continuousOn cF)
  have cf : Continuous f := cg.comp_continuous (continuous_id.max continuous_const)
    (fun s => le_max_right s 0)
  have gb (s : ℝ) (hs : 0≤s) : |f s|≤M := by
    simpa only [f,g,max_eq_left hs,abs_sub_comm (sigma*_)] using force s hs
  have hd (s : ℝ) (hs : 0≤s) : HasDerivWithinAt (fun t => L (u t)) ((-sigma)*L (u s)+f s) (Ici 0) s := by
    convert L.hasFDerivAt.comp_hasDerivWithinAt s (spec s hs).2 using 1
    simp [f,g,max_eq_left hs,u]; ring
  have bd (s : ℝ) (hs : 0≤s) : |L (u s)|≤‖L‖*B := (L.le_opNorm _).trans
    (mul_le_mul_of_nonneg_left (spec s hs).1 (norm_nonneg L))
  have hn := (neg_pos.mpr stable).ne'
  have ie := perronScalar_unique (p:=0) hn cf gb hd bd
    (fun h => False.elim (by linarith only [stable,h])) 0 le_rfl
  have eb := perronScalar_bound (p:=0) hn cf gb (t:=0) le_rfl
  rw [←ie,abs_zero,zero_add,abs_of_pos (neg_pos.mpr stable)] at eb
  exact eb

/-- Operator residual and quadratic/cubic forcing on the actual physical orbit. -/
theorem left_boundary_approx {b X} (fr : Frame b X) {p : CutoffPoint} (hp : p∈U)
    (L : ProfilePoint →L[ℝ] ℝ) {sigma C B : ℝ} (stable : sigma<0)
    (small : B≤1/100) (size : ∀ t≥0, ‖physicalPath b X p t‖≤B)
    (defect : ∀ t≥0, |L (baseMatrix (physicalPath b X p t))-sigma*L (physicalPath b X p t)|≤C) :
    |L (trace b X p)| ≤ (C+‖L‖*(64*B^2+50*B^3))/(-sigma) := by
  apply left_boundary_perron fr hp L stable
  intro t ht
  let v := physicalPath b X p t
  have sv : ‖v‖≤B := size t ht
  have Bpos := (norm_nonneg v).trans sv
  have aux := QuadraticField.cubic_remainder (sv.trans small)
  have q := QuadraticField.Q_bound v v
  have res : ‖baseField v-baseMatrix v‖≤64*B^2+50*B^3 := by
    have tri := norm_add_le (baseField v-baseMatrix v-QuadraticField.Q v v) (QuadraticField.Q v v)
    rw [sub_add_cancel] at tri
    nlinarith only [tri,q,aux,pow_le_pow_left₀ (norm_nonneg v) sv 2,pow_le_pow_left₀ (norm_nonneg v) sv 3]
  calc
    |L (baseField v)-sigma*L v| =
      |(L (baseMatrix v)-sigma*L v)+L (baseField v-baseMatrix v)| := by rw [map_sub]; ring_nf
    _ ≤ _ := abs_add_le _ _
    _ ≤ _ := add_le_add (defect t ht) ((L.le_opNorm _).trans
      (mul_le_mul_of_nonneg_left res (norm_nonneg L)))

theorem left_boundary_operator {b X} (fr : Frame b X) {p : CutoffPoint} (hp : p∈U)
    (L : ProfilePoint →L[ℝ] ℝ) {sigma : ℝ} (stable : sigma<0) :
    let B := 200*‖p‖
    |L (trace b X p)| ≤ (‖L.comp baseMatrix - sigma • L‖*B+‖L‖*(64*B^2+50*B^3))/(-sigma) := by
  dsimp only
  apply left_boundary_approx fr hp L stable
  · have pn : ‖p‖<2/10^23 := mem_ball_zero_iff.mp hp
    linarith
  · intro t ht; exact (physicalPath_spec fr hp t ht).1
  · intro t ht
    exact ((L.comp baseMatrix - sigma • L).le_opNorm _).trans
      (mul_le_mul_of_nonneg_left (physicalPath_spec fr hp t ht).1 (norm_nonneg _))

#print axioms left_boundary_perron
#print axioms left_boundary_approx
#print axioms left_boundary_operator
end HopfSpec.LeftFrame
