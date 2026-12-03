import HopfSpec.SlowSection

noncomputable section
open Set Metric
namespace HopfSpec

abbrev SectionTarget := {a : ℝ // |a| ≤ 8/10^16}
abbrev SectionParameters := (fastFiber 1) × SectionTarget

/-- The unique fast entrance coordinate for the prescribed slow coordinate and fast target. -/
def selectedFast (d : FirstJoinData) (cert : UpstreamControl d) (u : SectionParameters) : ℝ :=
  (common_fast_targets d cert u.1.property u.2.property).exists.choose

theorem selected_fast_spec (d : FirstJoinData) (cert : UpstreamControl d) (u : SectionParameters) :
    selectedFast d cert u ∈ fastFiber 0 ∧ sectionFast d u.1 (selectedFast d cert u)=u.2 :=
  (common_fast_targets d cert u.1.property u.2.property).exists.choose_spec

theorem selected_fast_eq_iff (d : FirstJoinData) (cert : UpstreamControl d) (u : SectionParameters) {t : ℝ} :
    t=selectedFast d cert u ↔ t ∈ fastFiber 0 ∧ sectionFast d u.1 t=u.2 := by
  refine ⟨fun ht => ht ▸ selected_fast_spec d cert u,?_⟩
  intro h
  exact (common_fast_targets d cert u.1.property u.2.property).unique h (selected_fast_spec d cert u)

private theorem fast_chord_lower_abs (d : FirstJoinData) (cert : UpstreamControl d)
    {x y z : ℝ} (hx : x ∈ fastFiber 0) (hy : y ∈ fastFiber 0) (hz : z ∈ fastFiber 1) :
    (Real.exp d.modes.gp)^4/2*|x-y| ≤ |sectionFast d z x-sectionFast d z y| := by
  have mono := (fast_section_range d cert hz).1.monotoneOn
  rcases le_total y x with h|h
  · rw [abs_of_nonneg (sub_nonneg.mpr h),abs_of_nonneg (sub_nonneg.mpr (mono hy hx h))]
    exact (fast_section_chord d cert hz hy hx h).1
  · rw [abs_sub_comm x, abs_sub_comm (sectionFast d z x),abs_of_nonneg (sub_nonneg.mpr h),
      abs_of_nonneg (sub_nonneg.mpr (mono hx hy h))]
    exact (fast_section_chord d cert hz hx hy h).1

/-- Uniform anisotropic estimate on the full closed slow-coordinate/target rectangle. -/
theorem selected_fast_stability (d : FirstJoinData) (cert : UpstreamControl d) (u v : SectionParameters) :
    |selectedFast d cert u-selectedFast d cert v| ≤
      (11/500)*|(u.1:ℝ)-v.1|+(2/(Real.exp d.modes.gp)^4)*|(u.2:ℝ)-v.2| := by
  let G := Real.exp d.modes.gp
  let x := selectedFast d cert u
  let y := selectedFast d cert v
  have hx := selected_fast_spec d cert u
  have hy := selected_fast_spec d cert v
  have lower := fast_chord_lower_abs d cert hx.1 hy.1 u.1.property
  have slow := slow_section_chord d cert hy.1 v.1.property u.1.property
  have eqn : sectionFast d u.1 x-sectionFast d u.1 y =
      ((u.2:ℝ)-v.2)+(sectionFast d v.1 y-sectionFast d u.1 y) := by
    rw [show sectionFast d u.1 x=(u.2:ℝ) from hx.2,show sectionFast d v.1 y=(v.2:ℝ) from hy.2]
    ring
  change G^4/2*|x-y| ≤ |sectionFast d u.1 x-sectionFast d u.1 y| at lower
  rw [eqn] at lower
  rw [abs_sub_comm (v.1:ℝ)] at slow
  have bound := lower.trans ((abs_add_le _ _).trans (add_le_add_left slow _))
  have gp : 0 < G := Real.exp_pos _
  calc |x-y| = (2/G^4)*(G^4/2*|x-y|) := by field_simp; ring
       _ ≤ _ := mul_le_mul_of_nonneg_left bound (by positivity : 0 ≤ 2/G^4)
       _ = _ := by change (2/G^4)*(_+11/1000*G^4*_) = _; dsimp only [G]; field_simp [(Real.exp_pos _).ne']; ring

theorem selected_fast_lipschitz (d : FirstJoinData) (cert : UpstreamControl d) :
    LipschitzWith 1 (selectedFast d cert) := by
  apply LipschitzWith.mk_one
  intro u v
  have z : |(u.1:ℝ)-v.1| ≤ dist u v := by
    change dist u.1 v.1 ≤ dist u v
    rw [Prod.dist_eq]; exact le_max_left _ _
  have a : |(u.2:ℝ)-v.2| ≤ dist u v := by
    change dist u.2 v.2 ≤ dist u v
    rw [Prod.dist_eq]; exact le_max_right _ _
  have gb := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 44000) (fast_gain_lower d.graph.1) 4
  have inv : 2/(Real.exp d.modes.gp)^4 ≤ 1/2 := (div_le_iff₀ (by positivity)).mpr (by linarith only [gb])
  exact (selected_fast_stability d cert u v).trans
    ((add_le_add (mul_le_mul_of_nonneg_left z (by norm_num)) (mul_le_mul inv a (abs_nonneg _) (by norm_num))).trans
      (by linarith only [dist_nonneg (x := u) (y := v)]))

/-- Sharp two-sided dependence on the target at fixed slow coordinate, including endpoints. -/
theorem selected_fast_target_chord (d : FirstJoinData) (cert : UpstreamControl d)
    (z : fastFiber 1) (a b : SectionTarget) (hab : (a:ℝ) ≤ b) :
    let G := Real.exp d.modes.gp
    let delta := selectedFast d cert (z,b)-selectedFast d cert (z,a)
    (2/(3*G^4))*((b:ℝ)-a) ≤ delta ∧ delta ≤ (2/G^4)*((b:ℝ)-a) := by
  let G := Real.exp d.modes.gp
  let x := selectedFast d cert (z,a)
  let y := selectedFast d cert (z,b)
  have hx := selected_fast_spec d cert (z,a)
  have hy := selected_fast_spec d cert (z,b)
  have hxy : x ≤ y := by
    by_contra! h
    have lt := (fast_section_range d cert z.property).1 hy.1 hx.1 h
    exact (not_lt_of_ge hab) ((show sectionFast d z y=(b:ℝ) from hy.2) ▸ (show sectionFast d z x=(a:ℝ) from hx.2) ▸ lt)
  obtain ⟨lo,hi⟩ := fast_section_chord d cert z.property hx.1 hy.1 hxy
  change G^4/2*(y-x) ≤ sectionFast d z y-sectionFast d z x at lo
  change sectionFast d z y-sectionFast d z x ≤ (3*G^4/2)*(y-x) at hi
  rw [show sectionFast d z y=(b:ℝ) from hy.2,show sectionFast d z x=(a:ℝ) from hx.2] at lo hi
  have gp : 0 < G := Real.exp_pos _
  change (2/(3*G^4))*((b:ℝ)-a) ≤ y-x ∧ y-x ≤ (2/G^4)*((b:ℝ)-a)
  constructor
  · rw [div_mul_eq_mul_div,div_le_iff₀ (by positivity)]
    linarith only [hi]
  · rw [div_mul_eq_mul_div,le_div_iff₀ (by positivity)]
    linarith only [lo]

end HopfSpec
