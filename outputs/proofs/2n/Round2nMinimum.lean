import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Tactic.Linarith

open Set Filter
open scoped Topology

namespace HopfSpec.LeftTailMinimum

/-- A negative interior minimum would force the flux, and therefore the state
derivative, to be strictly negative immediately to the right of the minimum. -/
theorem nonneg {z j a : ℝ → ℝ} {c : ℝ}
    (hz : ContinuousOn z (Iic c)) (_hj : ContinuousOn j (Iic c))
    (lim : Tendsto z atBot (𝓝 0)) (hc : 0 ≤ z c)
    (dz : ∀ t, t < c → HasDerivAt z (a t * j t) t)
    (ha : ∀ t, t < c → 0 < a t)
    (dj : ∀ t, t < c → z t < 0 → j t = 0 → ∃ d : ℝ, d < 0 ∧ HasDerivAt j d t) :
    ∀ t, t ≤ c → 0 ≤ z t := by
  intro t htc
  by_contra! hneg
  obtain ⟨p, hp⟩ := eventually_atBot.1 (lim.eventually (Ioi_mem_nhds hneg))
  let l := min p t - 1
  have hlt : l < t := by dsimp [l]; linarith [min_le_right p t]
  have hlp : l ≤ p := by dsimp [l]; linarith [min_le_left p t]
  have hlz : z t < z l := hp l hlp
  have htmem : t ∈ Icc l c := ⟨hlt.le, htc⟩
  obtain ⟨x, hx, hm⟩ := isCompact_Icc.exists_isMinOn ⟨t, htmem⟩ (hz.mono fun _ h => h.2)
  have hxt : z x ≤ z t := hm htmem
  have hxn : z x < 0 := hxt.trans_lt hneg
  have hlx : l < x := lt_of_le_of_ne hx.1 (fun e => by rw [← e] at hxt; linarith)
  have hxc : x < c := lt_of_le_of_ne hx.2 (fun e => by rw [e] at hxn; linarith)
  have hzero := (hm.isLocalMin (Icc_mem_nhds hlx hxc)).hasDerivAt_eq_zero (dz x hxc)
  have hjx : j x = 0 := (mul_eq_zero.mp hzero).resolve_left (ha x hxc).ne'
  obtain ⟨d, hd, hdj⟩ := dj x hxc hxn hjx
  have hs := (hasDerivAt_iff_tendsto_slope.mp hdj).mono_left (nhdsGT_le_nhdsNE x)
  have hright : ∀ᶠ y in 𝓝[>] x, j y < 0 := by
    filter_upwards [hs.eventually (Iio_mem_nhds hd), self_mem_nhdsWithin] with y hxy hy
    have hpos : 0 < y-x := sub_pos.mpr hy
    change slope j x y < 0 at hxy
    rw [slope_def_field, hjx, sub_zero] at hxy
    simpa using (div_lt_iff₀ hpos).mp hxy
  obtain ⟨b, hb, hsub⟩ := mem_nhdsGT_iff_exists_Ioo_subset.mp hright
  let u := min b c
  have hxu : x < u := lt_min hb hxc
  have huc : u ≤ c := min_le_right _ _
  have hdec : StrictAntiOn z (Icc x u) := by
    apply strictAntiOn_of_deriv_neg (convex_Icc _ _) (hz.mono fun _ h => h.2.trans huc)
    intro y hy
    rw [interior_Icc] at hy
    have hyc := hy.2.trans_le huc
    rw [(dz y hyc).deriv]
    exact mul_neg_of_pos_of_neg (ha y hyc) (hsub ⟨hy.1, hy.2.trans_le (min_le_left _ _)⟩)
  exact (not_lt_of_ge (hm (show u ∈ Icc l c from ⟨hlx.le.trans hxu.le, huc⟩)))
    (hdec (left_mem_Icc.mpr hxu.le) (right_mem_Icc.mpr hxu.le) hxu)

#print axioms nonneg
end HopfSpec.LeftTailMinimum

