import HopfSpec.Calibration
import Round2nMinimum

noncomputable section
open Filter Set
open scoped Topology
namespace HopfSpec.FluxMaximum

private theorem growing_weight {w f : ℝ → ℝ} (hp : ∀ t, 0 < w t) (wm : Monotone w)
    (M : Monotone fun t => w t*f t) (lim : Tendsto f atBot (𝓝 0)) (x : ℝ) : 0 ≤ f x := by
  by_contra! neg
  obtain ⟨q,hq⟩ := eventually_atBot.mp (lim.eventually (Ioi_mem_nhds (show f x < 0 from neg)))
  let t := min q x
  have hx : t ≤ x := min_le_right _ _
  have ft : f x < f t := hq t (min_le_left _ _)
  have bound : w t*f t ≤ w x*f x := M hx
  by_cases s : 0 ≤ f t
  · exact (not_lt_of_ge ((mul_nonneg (hp t).le s).trans bound)) (mul_neg_of_pos_of_neg (hp x) neg)
  · have low := mul_le_mul_of_nonpos_right (wm hx) (le_of_not_ge s)
    exact (not_lt_of_ge (low.trans bound)) (mul_lt_mul_of_pos_left ft (hp x))

private theorem mono {u du : ℝ → ℝ} (d : ∀ t, HasDerivAt u (du t) t)
    (p : ∀ t, 0≤du t) : Monotone u :=
  monotone_of_deriv_nonneg (fun t => (d t).differentiableAt) (fun t => (d t).deriv ▸ p t)

/-- A nonnegative cooperative flux on the line. Only the left limit of
the flux and the two fuel limits are required. Both coefficients may vanish. -/
theorem bounds {z j a b : ℝ → ℝ} (ca : Continuous a)
    (ha : ∀ t, 0 ≤ a t) (hb : ∀ t, 0 ≤ b t)
    (dz : ∀ t, HasDerivAt z (a t*j t) t)
    (dj : ∀ t, HasDerivAt j (b t*z t-a t*j t) t)
    (zl : Tendsto z atBot (𝓝 0)) (jl : Tendsto j atBot (𝓝 0))
    (zr : Tendsto z atTop (𝓝 1)) :
    Monotone z ∧ ∀ t, 0 ≤ z t ∧ z t ≤ 1 ∧ 0 ≤ j t := by
  let A (s : ℝ) := ∫ t in (0:ℝ)..s, a t
  let w (s : ℝ) := Real.exp (A s)
  have da (s : ℝ) : HasDerivAt A (a s) s :=
    intervalIntegral.integral_hasDerivAt_right (ca.intervalIntegrable _ _)
      ca.aestronglyMeasurable.stronglyMeasurableAtFilter ca.continuousAt
  have dw s : HasDerivAt w (w s*a s) s := (da s).exp
  have wp s : 0 < w s := Real.exp_pos _
  have wm : Monotone w := mono dw (fun s => mul_nonneg (wp s).le (ha s))
  have em : Monotone (fun t => w t*(z t*j t)) := by
    apply mono (fun s => (dw s).mul ((dz s).mul (dj s)))
    intro s
    nlinarith only [mul_nonneg (mul_nonneg (wp s).le (ha s)) (sq_nonneg (j s)),
      mul_nonneg (mul_nonneg (wp s).le (hb s)) (sq_nonneg (z s))]
  have zj (t : ℝ) : 0 ≤ z t*j t :=
    growing_weight wp wm em (by simpa using zl.mul jl) t
  have sm : Monotone (fun t => z t*z t) := by
    apply mono (fun s => (dz s).mul (dz s))
    intro t; nlinarith only [mul_nonneg (ha t) (zj t)]
  have zn (t : ℝ) : 0 ≤ z t := by
    by_contra! neg
    obtain ⟨p,hp⟩ := eventually_atTop.mp (zr.eventually (Ioi_mem_nhds (show (0:ℝ)<1 by norm_num)))
    let r := max p t
    have tr : t ≤ r := le_max_right _ _
    have rp : 0 < z r := hp r (le_max_left _ _)
    obtain ⟨s,hs,e⟩ := intermediate_value_Icc tr (fun x _ => (dz x).continuousAt.continuousWithinAt)
      (show (0:ℝ) ∈ Icc (z t) (z r) from ⟨neg.le,rp.le⟩)
    have h : z t*z t ≤ z s*z s := sm hs.1
    rw [e,mul_zero] at h
    exact (not_lt_of_ge h) (mul_pos_of_neg_of_neg neg neg)
  have fm : Monotone (fun t => w t*j t) := by
    apply mono (fun s => (dw s).mul (dj s))
    intro t; nlinarith only [mul_nonneg (mul_nonneg (wp t).le (hb t)) (zn t)]
  have jn := growing_weight wp wm fm jl
  have zm := mono dz (fun s => mul_nonneg (ha s) (jn s))
  refine ⟨zm, fun t => ⟨zn t,?_,jn t⟩⟩
  exact le_of_tendsto_of_tendsto tendsto_const_nhds zr (eventually_atTop.mpr ⟨t,fun s h => zm h⟩)

/-- The integrating-factor energy used in the sign proof. -/
theorem energy_deriv {z j a b w : ℝ → ℝ} {t : ℝ}
    (dw : HasDerivAt w (w t*a t) t)
    (dz : HasDerivAt z (a t*j t) t) (dj : HasDerivAt j (b t*z t-a t*j t) t) :
    HasDerivAt (fun s => w s*(z s*j s)) (w t*(a t*(j t)^2+b t*(z t)^2)) t := by
  convert dw.mul (dz.mul dj) using 1; ring

/-- Continuous b rules out departure from zero at a finite point. -/
theorem fuel_pos {z j a b : ℝ → ℝ} (ca : Continuous a) (cb : Continuous b)
    (ha : ∀ t, 0 ≤ a t) (hb : ∀ t, 0 ≤ b t)
    (dz : ∀ t, HasDerivAt z (a t*j t) t)
    (dj : ∀ t, HasDerivAt j (b t*z t-a t*j t) t)
    (zl : Tendsto z atBot (𝓝 0)) (jl : Tendsto j atBot (𝓝 0))
    (zr : Tendsto z atTop (𝓝 1)) (t : ℝ) : 0 < z t := by
  obtain ⟨zm,H⟩ := bounds ca ha hb dz dj zl jl zr
  let y s := z s+j s
  have dy s : HasDerivAt y (b s*z s) s := by
    convert (dz s).add (dj s) using 1; ring
  have yd : Differentiable ℝ y := fun s => (dy s).differentiableAt
  have yl : Tendsto y atBot (𝓝 0) := by simpa [y] using zl.add jl
  by_contra! hn
  have hz (s : ℝ) (hs : s ≤ t) : z s=0 := le_antisymm ((zm hs).trans hn) (H s).1
  have back : AntitoneOn y (Iic t) := by
    apply antitoneOn_of_deriv_nonpos (convex_Iic _) yd.continuous.continuousOn yd.differentiableOn
    intro s hs
    rw [(dy s).deriv,hz s (show s∈Iic t from interior_subset hs),mul_zero]
  have yt : y t ≤ 0 := le_of_tendsto_of_tendsto tendsto_const_nhds yl
    (eventually_atBot.mpr ⟨t,fun s hs => back (show s∈Iic t from hs) (by exact Set.right_mem_Iic) hs⟩)
  let B (s : ℝ) := ∫ v in (0:ℝ)..s, b v
  let v (s : ℝ) := Real.exp (-B s)
  have dB s : HasDerivAt B (b s) s := intervalIntegral.integral_hasDerivAt_right
    (cb.intervalIntegrable _ _) cb.aestronglyMeasurable.stronglyMeasurableAtFilter cb.continuousAt
  have dv s : HasDerivAt v (v s*(-b s)) s := (dB s).neg.exp
  have d s := (dv s).mul (dy s)
  have forward : Antitone (fun s => v s*y s) := by
    apply antitone_of_deriv_nonpos (fun s => (d s).differentiableAt)
    intro s; rw [(d s).deriv]; dsimp [y]
    nlinarith only [mul_nonneg (mul_nonneg (show 0≤v s from (Real.exp_pos _).le) (hb s)) (H s).2.2,
      show Real.exp (-B s)=v s from rfl]
  obtain ⟨p,hp⟩ := eventually_atTop.mp (zr.eventually (Ioi_mem_nhds (show (0:ℝ)<1 by norm_num)))
  let r:=max t p
  have yr : 0<y r := add_pos_of_pos_of_nonneg (hp r (le_max_right _ _)) (H r).2.2
  exact (not_lt_of_ge ((forward (show t≤r from le_max_left _ _)).trans
    (mul_nonpos_of_nonneg_of_nonpos (Real.exp_pos _).le yt))) (mul_pos (Real.exp_pos _) yr)

#print axioms energy_deriv
#print axioms fuel_pos
#print axioms bounds
end HopfSpec.FluxMaximum
