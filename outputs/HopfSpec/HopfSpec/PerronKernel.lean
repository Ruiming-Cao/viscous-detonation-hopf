import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Topology.ContinuousMap.Bounded.Normed

noncomputable section
open Set Filter MeasureTheory
open scoped Topology Interval BoundedContinuousFunction
namespace HopfSpec

private def kernelWeight (c s : ℝ) := Real.exp (-c*s)
private def weightedForce (c : ℝ) (f : ℝ → ℝ) (s : ℝ) := kernelWeight c s*f s
private def boundaryValue (c p : ℝ) (f : ℝ → ℝ) :=
  if c < 0 then p else -(∫ s in Ioi (0:ℝ), weightedForce c f s)

/-- In reversed space the negative mode is fixed at zero time, while the
positive mode is fixed by boundedness at infinity. -/
def perronScalar (c p : ℝ) (f : ℝ → ℝ) (t : ℝ) :=
  Real.exp (c*t)*(boundaryValue c p f + ∫ s in (0:ℝ)..t, weightedForce c f s)

private theorem weight_cont (c : ℝ) : Continuous (kernelWeight c) :=
  Real.continuous_exp.comp (continuous_const.mul continuous_id)
private theorem force_cont (c : ℝ) {f : ℝ → ℝ} (hf : Continuous f) :
    Continuous (weightedForce c f) := (weight_cont c).mul hf

theorem perronScalar_deriv (c p : ℝ) {f : ℝ → ℝ} (hf : Continuous f) (t : ℝ) :
    HasDerivAt (perronScalar c p f) (c*perronScalar c p f t+f t) t := by
  have h := force_cont c hf
  have hd := intervalIntegral.integral_hasDerivAt_right (h.intervalIntegrable 0 t)
    h.aestronglyMeasurable.stronglyMeasurableAtFilter h.continuousAt
  have he : HasDerivAt (fun t : ℝ => Real.exp (c*t)) (Real.exp (c*t)*c) t := by
    simpa using (((hasDerivAt_id t).const_mul c).exp)
  convert he.mul (hd.const_add (boundaryValue c p f)) using 1
  have hcancel : Real.exp (c*t)*kernelWeight c t = 1 := by
    rw [kernelWeight,← Real.exp_add]; ring_nf; exact Real.exp_zero
  unfold perronScalar weightedForce
  linear_combination -(f t)*hcancel

theorem perronScalar_initial {c : ℝ} (hc : c < 0) (p : ℝ) (f : ℝ → ℝ) :
    perronScalar c p f 0 = p := by simp [perronScalar,boundaryValue,hc]

private theorem weighted_integrable {c : ℝ} (hc : 0 < c) {f : ℝ → ℝ} (hf : Continuous f)
    {M : ℝ} (hM : ∀ s ≥ 0, |f s| ≤ M) {t : ℝ} (ht : 0 ≤ t) :
    IntegrableOn (weightedForce c f) (Ioi t) := by
  apply ((integrableOn_exp_mul_Ioi (neg_neg_of_pos hc) t).mul_const M).mono'
    (force_cont c hf).aestronglyMeasurable
  filter_upwards [ae_restrict_mem (μ := volume) (measurableSet_Ioi (a := t))] with s hs
  simpa [weightedForce,kernelWeight,Real.norm_eq_abs,abs_mul,abs_of_pos (Real.exp_pos _)] using
    mul_le_mul_of_nonneg_left (hM s (ht.trans hs.le)) (Real.exp_pos (-c*s)).le

private theorem weight_integral {c : ℝ} (hc : c ≠ 0) (t : ℝ) :
    (∫ x in (0:ℝ)..t, kernelWeight c x) = (Real.exp (-c*t)-1)/(-c) := by
  have h (x : ℝ) : HasDerivAt (fun s : ℝ => Real.exp (-c*s)/(-c)) (kernelWeight c x) x := by
    convert ((((hasDerivAt_id x).const_mul (-c)).exp).div_const (-c)) using 1
    unfold kernelWeight; field_simp
  have hi := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (a := (0:ℝ)) (b := t) (fun x _ => h x) ((weight_cont c).intervalIntegrable _ _)
  rw [hi]; simp only [mul_zero,Real.exp_zero]; ring

theorem perronScalar_bound {c p M t : ℝ} {f : ℝ → ℝ} (hc : c ≠ 0) (hf : Continuous f)
    (hM : ∀ s ≥ 0, |f s| ≤ M) (ht : 0 ≤ t) :
    |perronScalar c p f t| ≤ |p| + M/|c| := by
  have hM₀ := (abs_nonneg _).trans (hM 0 le_rfl)
  have cancel : Real.exp (c*t)*Real.exp (-c*t) = 1 := by
    rw [← Real.exp_add]; simp [neg_mul]
  have bound s (hs : 0 ≤ s) : ‖weightedForce c f s‖ ≤ kernelWeight c s*M := by
    simpa [weightedForce,kernelWeight,Real.norm_eq_abs,abs_mul,abs_of_pos (Real.exp_pos _)] using
      mul_le_mul_of_nonneg_left (hM s hs) (Real.exp_pos (-c*s)).le
  rcases lt_or_gt_of_ne hc with hn|hp
  · have h := (intervalIntegral.norm_integral_le_integral_norm (f := weightedForce c f) (μ := volume) ht).trans
      (intervalIntegral.integral_mono_on ht ((force_cont c hf).norm.intervalIntegrable _ _)
        (((weight_cont c).mul continuous_const).intervalIntegrable _ _) (fun x hx => bound x hx.1))
    rw [intervalIntegral.integral_mul_const,weight_integral hc] at h
    rw [perronScalar,boundaryValue,if_pos hn,abs_mul,abs_of_pos (Real.exp_pos _),abs_of_neg hn]
    have he : Real.exp (c*t) ≤ 1 := Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg hn.le ht)
    have hb := mul_le_mul_of_nonneg_left ((abs_add_le _ _).trans (add_le_add_left h |p|)) (Real.exp_pos (c*t)).le
    refine hb.trans ?_
    have hd : 0 ≤ Real.exp (c*t)*(M / (-c)) := mul_nonneg (Real.exp_pos _).le (div_nonneg hM₀ (neg_pos.mpr hn).le)
    have hmul := mul_le_mul_of_nonneg_right he (abs_nonneg p)
    calc
      _ = Real.exp (c*t)*|p| + M/(-c) - Real.exp (c*t)*(M/(-c)) := by
        linear_combination (M/(-c))*cancel
      _ ≤ _ := by linarith only [hd,hmul]
  · have int := weighted_integrable hp hf hM (t := (0:ℝ)) le_rfl
    have int' := weighted_integrable hp hf hM ht
    have split := setIntegral_union (μ := volume) (s := Ioc 0 t) (t := Ioi t)
      Ioc_disjoint_Ioi_same measurableSet_Ioi (int.mono_set Ioc_subset_Ioi_self) int'
    rw [Ioc_union_Ioi_eq_Ioi ht,← intervalIntegral.integral_of_le ht] at split
    have htform : perronScalar c p f t = -Real.exp (c*t)*(∫ s in Ioi t, weightedForce c f s) := by
      rw [perronScalar,boundaryValue,if_neg (not_lt.mpr hp.le),split]; ring
    have imp := norm_integral_le_integral_norm (μ := volume.restrict (Ioi t)) (weightedForce c f)
    have hm := integral_mono_ae int'.norm ((integrableOn_exp_mul_Ioi (neg_neg_of_pos hp) t).mul_const M)
      ((ae_restrict_mem (μ := volume) (measurableSet_Ioi (a := t))).mono fun s hs => bound s (ht.trans hs.le))
    change _ ≤ ∫ x in Ioi t, Real.exp (-c*x)*M at hm
    rw [integral_mul_const,integral_exp_mul_Ioi (neg_neg_of_pos hp)] at hm
    rw [htform,abs_mul,abs_neg,abs_of_pos (Real.exp_pos _),abs_of_pos hp]
    refine (mul_le_mul_of_nonneg_left (imp.trans hm) (Real.exp_pos _).le).trans ?_
    have hEq : Real.exp (c*t)*(-Real.exp (-c*t)/(-c)*M) = M/c := by
      linear_combination (M/c)*cancel
    linarith only [hEq,abs_nonneg p]

theorem perronScalar_sub {c p q : ℝ} {f g : ℝ → ℝ} (hc : c ≠ 0)
    (hf : Continuous f) (hg : Continuous g) {M N : ℝ}
    (hM : ∀ s ≥ 0, |f s| ≤ M) (hN : ∀ s ≥ 0, |g s| ≤ N) (t : ℝ) :
    perronScalar c p f t - perronScalar c q g t = perronScalar c (p-q) (fun x => f x-g x) t := by
  have hforce : weightedForce c (fun x => f x-g x) = fun x => weightedForce c f x-weightedForce c g x :=
    funext fun x => mul_sub _ _ _
  have hval : boundaryValue c (p-q) (fun x => f x-g x) = boundaryValue c p f-boundaryValue c q g := by
    rcases lt_or_gt_of_ne hc with hn|hp
    · simp [boundaryValue,hn]
    · simp only [boundaryValue,if_neg (not_lt.mpr hp.le),hforce]
      rw [integral_sub (weighted_integrable hp hf hM le_rfl) (weighted_integrable hp hg hN le_rfl)]
      ring
  simp only [perronScalar,hforce,hval,intervalIntegral.integral_sub
    ((force_cont c hf).intervalIntegrable 0 t) ((force_cont c hg).intervalIntegrable 0 t)]
  ring

/-- Boundedness determines the missing boundary value for every growing mode. -/
theorem perronScalar_unique {c p M B : ℝ} {f u : ℝ → ℝ} (hc : c ≠ 0) (hf : Continuous f)
    (hM : ∀ s ≥ 0, |f s| ≤ M) (hu : ∀ t ≥ 0, HasDerivWithinAt u (c*u t+f t) (Ici 0) t)
    (hb : ∀ t ≥ 0, |u t| ≤ B) (h₀ : c < 0 → u 0=p) :
    ∀ t ≥ 0, u t = perronScalar c p f t := by
  let g := perronScalar c p f
  let D := fun t => Real.exp (-c*t)*(u t-g t)
  have hd (t : ℝ) (ht : 0 ≤ t) : HasDerivWithinAt D 0 (Ici 0) t := by
    have he := (((hasDerivAt_id t).const_mul (-c)).exp).hasDerivWithinAt (s := Ici 0)
    convert he.mul ((hu t ht).sub (perronScalar_deriv c p hf t).hasDerivWithinAt) using 1
    dsimp only [g,id_eq]; ring
  have constD (t : ℝ) (ht : 0 ≤ t) : D t=D 0 := by
    have h := (convex_Ici (0:ℝ)).norm_image_sub_le_of_norm_hasDerivWithin_le hd
      (C := (0:ℝ)) (by simp) (left_mem_Ici (a := (0:ℝ))) ht
    exact sub_eq_zero.mp (norm_le_zero_iff.mp (by simpa using h))
  have zeroD : D 0=0 := by
    rcases lt_or_gt_of_ne hc with hn|hp
    · simp [D,g,perronScalar_initial hn,h₀ hn]
    · let B' := B+(|p|+M/|c|)
      have bd (t : ℝ) (ht : 0 ≤ t) : |D t| ≤ Real.exp (-c*t)*B' := by
        simp only [D,abs_mul,abs_of_pos (Real.exp_pos _)]
        exact mul_le_mul_of_nonneg_left ((abs_sub _ _).trans (add_le_add (hb t ht)
          (perronScalar_bound hc hf hM ht))) (Real.exp_pos _).le
      have lim : Tendsto (fun t : ℝ => Real.exp (-c*t)*B') atTop (𝓝 0) := by
        have hz := Real.tendsto_exp_neg_atTop_nhds_zero.comp ((tendsto_const_mul_atTop_of_pos hp).mpr tendsto_id)
        simpa [Function.comp_def,neg_mul] using hz.mul_const B'
      have hn : |D 0| ≤ 0 := le_of_tendsto_of_tendsto tendsto_const_nhds lim
        ((eventually_ge_atTop (0:ℝ)).mono fun t ht => by simpa [constD t ht] using bd t ht)
      exact abs_eq_zero.mp (le_antisymm hn (abs_nonneg _))
  intro t ht
  have hz : Real.exp (-c*t)*(u t-g t)=0 := (constD t ht).trans zeroD
  exact sub_eq_zero.mp ((mul_eq_zero.mp hz).resolve_left (Real.exp_pos _).ne')

end HopfSpec
