import Round2qOrbit
import Round2nMinimum

noncomputable section
open Set Filter
open scoped Topology
namespace HopfSpec.MixedReport

private theorem level_stays_below {f : ℝ → ℝ} {s m : ℝ}
    (cf : Continuous f) (start : m < f s)
    (up : ∀ x, s < x → f x = m → ∃ v : ℝ, 0 < v ∧ HasDerivAt f v x) :
    ∀ t ≥ s, m < f t := by
  intro t ht
  by_contra! bad
  let K := {x ∈ Icc s t | f x ≤ m}
  have closed : IsClosed K := isClosed_Icc.isClosed_le cf.continuousOn continuousOn_const
  have compact : IsCompact K := isCompact_Icc.of_isClosed_subset closed (fun _ h => h.1)
  have tk : t ∈ K := ⟨⟨ht,le_rfl⟩,bad⟩
  obtain ⟨a,ha,first⟩ := compact.exists_isMinOn ⟨t,tk⟩ continuousOn_id
  have sa : s < a := lt_of_le_of_ne ha.1.1 (fun e => not_le_of_gt start (e ▸ ha.2))
  have hit : f a = m := by
    obtain ⟨b,hb,eqn⟩ := intermediate_value_Icc' sa.le cf.continuousOn
      (show m ∈ Icc (f a) (f s) from ⟨ha.2,start.le⟩)
    have ab : a ≤ b := first (show b ∈ K from ⟨⟨hb.1,hb.2.trans ha.1.2⟩,eqn.le⟩)
    exact (le_antisymm ab hb.2).symm ▸ eqn
  obtain ⟨v,hv,dv⟩ := up a sa hit
  have lim := (hasDerivAt_iff_tendsto_slope.mp dv).mono_left (nhdsLT_le_nhdsNE a)
  have pos := lim.eventually (Ioi_mem_nhds hv)
  have near : ∀ᶠ b in 𝓝[<] a, b ∈ Ico s a := Ico_mem_nhdsLT sa
  have both := near.and pos
  obtain ⟨b,⟨hb,hpos⟩⟩ := both.exists
  have fb : m < f b := lt_of_not_ge (fun h => not_le_of_gt hb.2
    (first (show b ∈ K from ⟨⟨hb.1,hb.2.le.trans ha.1.2⟩,h⟩)))
  change 0 < slope f a b at hpos
  rw [slope_def_field,hit] at hpos
  exact not_lt_of_ge (div_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr fb.le)
    (sub_nonpos.mpr hb.2.le)) hpos

/-- Cold values of the energy imply a positive volume velocity on the marker,
    regardless of the other two coordinates or the activation parameter. -/
theorem cold_marker_right {a s : ℝ} {W : ℝ → ProfilePoint}
    (ode : ∀ t, HasDerivAt W (profileField a (W t)) t)
    (start : marker < W s 0)
    (cold : ∀ t ≥ s, W t 1 ≤ ignitionTemp) :
    ∀ t ≥ s, marker < W t 0 := by
  let f := fun t => W t 0
  have derivF t : HasDerivAt f (profileField a (W t) 0) t :=
    hasDerivAt_pi.mp (ode t) 0
  apply level_stays_below (continuous_iff_continuousAt.mpr fun t => (derivF t).continuousAt) start
  intro t st hit
  change W t 0 = marker at hit
  refine ⟨_,?_,derivF t⟩
  have v : 0 < W t 0 := by rw [hit]; linarith only [marker_bounds.1]
  rw [profileField_eq_components a v.ne']
  change 0 < gasMomentum (W t 0) (W t 1)/diffusivity
  apply div_pos _ (by norm_num [diffusivity])
  rw [hit]; unfold gasMomentum gammaG freshEnergy
  have lo := marker_bounds.1
  have hi := marker_bounds.2
  have en := cold t st.le
  unfold ignitionTemp at en
  nlinarith only [lo,hi,en,mul_nonneg (sub_nonneg.mpr lo) (sub_nonneg.mpr hi)]

#print axioms cold_marker_right
end HopfSpec.MixedReport
