import HopfSpec.BurntResidualSmooth

noncomputable section
open Set Filter Metric
open scoped Topology
namespace HopfSpec

/-- A volume section and its surrounding rational box in physical profile coordinates. -/
def phaseBox (x : ProfilePoint) : Prop :=
  x 0 ∈ Icc (62/100) (64/100) ∧ x 1 ∈ Icc (28/100) (32/100) ∧
  x 2 ∈ Icc (90/100) (98/100) ∧ x 3 ∈ Icc (4/100) (9/100)

def phaseEntry (x : ProfilePoint) : Prop :=
  x 0 ∈ Icc (marker-2/10000) (marker-1/10000) ∧ x 1 ∈ Icc (297/1000) (299/1000) ∧
  x 2 ∈ Icc (933/1000) (936/1000) ∧ x 3 ∈ Icc (64/1000) (67/1000)

theorem marker_bounds : 628005/1000000 ≤ marker ∧ marker ≤ 628015/1000000 := by
  change _ ≤ (zndVolume 0+1)/2 ∧ (zndVolume 0+1)/2 ≤ _
  constructor <;> linarith only [burntVolume_certified.1,burntVolume_certified.2]

theorem phase_entry_tube {x y : ProfilePoint} (entry : phaseEntry x)
    (hy : y ∈ closedBall x (1/1000)) : phaseBox y := by
  have hd (i : Fin 4) : |y i-x i| ≤ 1/1000 := (dist_le_pi_dist y x i).trans hy
  obtain ⟨v,e,z,j⟩ := entry
  refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩⟩
  all_goals first
    | linarith only [v.1,v.2,marker_bounds.1,marker_bounds.2,(abs_le.mp (hd 0)).1,(abs_le.mp (hd 0)).2]
    | linarith only [e.1,e.2,(abs_le.mp (hd 1)).1,(abs_le.mp (hd 1)).2]
    | linarith only [z.1,z.2,(abs_le.mp (hd 2)).1,(abs_le.mp (hd 2)).2]
    | linarith only [j.1,j.2,(abs_le.mp (hd 3)).1,(abs_le.mp (hd 3)).2]

theorem phase_box_field {a : ℝ} (ha : a ∈ Icc leftParam rightParam)
    {x : ProfilePoint} (hx : phaseBox x) :
    3 ≤ profileField a x 0 ∧ profileField a x 0 ≤ 4 ∧ ‖profileField a x‖ ≤ 10 := by
  obtain ⟨v,e,z,j⟩ := hx
  have vv : 0 < x 0 := by linarith only [v.1]
  have v1 : 0 ≤ 1-x 0 := by linarith only [v.2]
  have lo := mul_le_mul v.1 (show 1-64/100 ≤ 1-x 0 by linarith only [v.2])
    (by norm_num) vv.le
  have hi := mul_le_mul v.2 (show 1-x 0 ≤ 1-62/100 by linarith only [v.1])
    v1 (by norm_num)
  have normal : 3 ≤ gasMomentum (x 0) (x 1)/diffusivity ∧ gasMomentum (x 0) (x 1)/diffusivity ≤ 4 := by
    unfold gasMomentum diffusivity gammaG freshEnergy
    constructor <;> linarith only [lo,hi,v.1,v.2,e.1,e.2]
  have esq : (x 0-1)^2 ≤ 1 := by nlinarith only [mul_nonneg vv.le v1,vv.le]
  have gE : -(1/2:ℝ) ≤ gasEnergy (x 0) (x 1) (x 2) (x 3) ∧
      gasEnergy (x 0) (x 1) (x 2) (x 3) ≤ 1/2 := by
    unfold gasEnergy gammaG freshEnergy heat
    constructor <;> linarith only [esq,sq_nonneg (x 0-1),v.1,v.2,e.1,e.2,z.1,z.2,j.1,j.2]
  have den : 0 < x 1-ignitionTemp := by unfold ignitionTemp; linarith only [e.1]
  have ex : -a/(x 1-ignitionTemp) ≤ -8 := by
    rw [div_le_iff₀ den]; unfold ignitionTemp leftParam at *
    linarith only [ha.1,e.2]
  have exp8 : 256 ≤ Real.exp 8 := by
    have h : (2:ℝ) ≤ Real.exp 1 := by linarith only [Real.add_one_le_exp (1:ℝ)]
    calc (256:ℝ) = 2^8 := by norm_num
         _ ≤ (Real.exp 1)^8 := pow_le_pow_left₀ (by norm_num) h _
         _ = Real.exp 8 := by simp
  have ign : ignition a (x 1) ≤ 1/256 := by
    rw [ignition,if_pos (sub_pos.mp den)]
    refine (Real.exp_le_exp.mpr ex).trans ?_
    rw [Real.exp_neg,←one_div]
    exact one_div_le_one_div_of_le (by norm_num) exp8
  have ir : 0 ≤ ignition a (x 1) := by rw [ignition,if_pos (sub_pos.mp den)]; exact (Real.exp_pos _).le
  have k := calibrated_rate_bounds ha
  have zz : 0 ≤ x 2 := by linarith only [z.1]
  have jj : 0 ≤ x 3 := by linarith only [j.1]
  have fuel := mul_le_mul (mul_le_mul k.2 ign ir (by norm_num)) z.2 zz (by norm_num)
  have fp : 0 ≤ rate a*ignition a (x 1)*x 2 := mul_nonneg (mul_nonneg (by linarith only [k.1]) ir) zz
  have sq := pow_le_pow_left₀ vv.le v.2 2
  have flux := mul_le_mul sq j.2 jj (by norm_num)
  rw [profileField_eq_components a vv.ne']
  refine ⟨normal.1,normal.2,(pi_norm_le_iff_of_nonneg (by norm_num)).mpr ?_⟩
  intro i
  fin_cases i
  · change |gasMomentum (x 0) (x 1)/diffusivity| ≤ 10
    exact abs_le.mpr ⟨by linarith only [normal.1],by linarith only [normal.2]⟩
  · change |x 0*gasEnergy (x 0) (x 1) (x 2) (x 3)/diffusivity| ≤ 10
    rw [abs_div,abs_mul,abs_of_pos vv]
    have h := mul_le_mul v.2 (abs_le.mpr gE) (abs_nonneg _) (by norm_num)
    rw [abs_of_pos (by norm_num [diffusivity] : 0 < diffusivity)]
    unfold diffusivity
    linarith only [h]
  · change |(x 0)^2*x 3/diffusivity| ≤ 10
    rw [abs_of_nonneg (div_nonneg (mul_nonneg (sq_nonneg _) jj) (by norm_num [diffusivity]))]
    unfold diffusivity; linarith only [flux]
  · change |rate a*ignition a (x 1)*x 2-(x 0)^2*x 3/diffusivity| ≤ 10
    unfold diffusivity
    exact abs_le.mpr ⟨by linarith only [flux,fp],by linarith only [fuel,mul_nonneg (sq_nonneg (x 0)) jj]⟩

/-- Quantitative uniqueness of the hitting time for any exact segment in the box. -/
theorem marker_secant {a l r : ℝ} (ha : a ∈ Icc leftParam rightParam)
    {u : ℝ → ProfilePoint} (sol : solvesOn (fun _ => profileField a) u l r)
    (box : ∀ t ∈ Icc l r, phaseBox (u t)) {x y : ℝ} (hx : x ∈ Icc l r) (hy : y ∈ Icc l r)
    (hxy : x ≤ y) : 3*(y-x) ≤ u y 0-u x 0 ∧ u y 0-u x 0 ≤ 4*(y-x) := by
  let v (t : ℝ) := u t 0
  have dv t (ht : t ∈ Icc l r) : HasDerivWithinAt v (profileField a (u t) 0) (Icc l r) t :=
    hasDerivWithinAt_pi.mp (sol t ht) 0
  have c : ContinuousOn v (Icc l r) := fun t ht => (dv t ht).continuousWithinAt
  have inn t (ht : t ∈ interior (Icc l r)) : HasDerivAt v (profileField a (u t) 0) t :=
    (dv t (interior_subset ht)).hasDerivAt (mem_interior_iff_mem_nhds.mp ht)
  have d : DifferentiableOn ℝ v (interior (Icc l r)) := fun t ht => (inn t ht).differentiableAt.differentiableWithinAt
  exact ⟨(convex_Icc l r).mul_sub_le_image_sub_of_le_deriv c d
    (fun t ht => by rw [(inn t ht).deriv]; exact (phase_box_field ha (box t (interior_subset ht))).1) x hx y hy hxy,
    (convex_Icc l r).image_sub_le_mul_sub_of_deriv_le c d
    (fun t ht => by rw [(inn t ht).deriv]; exact (phase_box_field ha (box t (interior_subset ht))).2.1) x hx y hy hxy⟩

end HopfSpec
