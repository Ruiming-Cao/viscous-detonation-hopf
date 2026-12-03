import Round2yEnergy
import Round2ySpeciesMax
noncomputable section
open Set Filter
open scoped Topology
namespace HopfSpec.ProfilePhysical

private theorem first_zero {v : ℝ → ℝ} (cv : Continuous v)
    {u t : ℝ} (ut : u≤t) (ini : 0<v u) (bad : v t≤0) :
    ∃ s∈Ioc u t, v s=0 ∧ ∀ r∈Ico u s, 0<v r := by
  let K:=Icc u t ∩ v ⁻¹' {0}
  obtain ⟨r,hr,er⟩:=intermediate_value_Icc' ut cv.continuousOn (show (0:ℝ)∈Icc (v t) (v u) from ⟨bad,ini.le⟩)
  have compact : IsCompact K := isCompact_Icc.inter_right (isClosed_singleton.preimage cv)
  obtain ⟨s,hs,least⟩:=compact.exists_isLeast (show K.Nonempty from ⟨r,hr,er⟩)
  have sz : v s=0 := hs.2
  have us : u<s := lt_of_le_of_ne hs.1.1 (by intro e; rw [←e] at sz; linarith)
  refine ⟨s,⟨us,hs.1.2⟩,sz,?_⟩
  intro w hw
  by_contra! ng
  obtain ⟨b,hb,hz⟩:=intermediate_value_Icc' hw.1 cv.continuousOn (show (0:ℝ)∈Icc (v w) (v u) from ⟨ng,ini.le⟩)
  exact (not_lt_of_ge (least (show b∈K from ⟨⟨hb.1,hb.2.trans (hw.2.le.trans hs.1.2)⟩,hz⟩))) (hb.2.trans_lt hw.2)

theorem gas_bounds_of_no_touch {a : ℝ} {W : ℝ → ProfilePoint}
    (ode : ∀ s, HasDerivAt W (profileField a (W s)) s)
    (left : Tendsto W atBot (𝓝 burntPoint))
    (species : ∀ s, W s 2+W s 3≤1)
    (no_touch : ∀ t, (∀ᶠ s in 𝓝[<] t, 0<W s 0) → W t 0=0 → 0<W t 1 → False) :
    ∀ t, 0<W t 0 ∧ 1/20≤W t 1 := by
  have cv : Continuous (fun s => W s 0) := continuous_iff_continuousAt.mpr
    (fun s => ((hasDerivAt_pi.mp (ode s)) 0).continuousAt)
  have L0 : Tendsto (fun s => W s 0) atBot (𝓝 (burntPoint 0)) :=
    (continuous_apply 0).continuousAt.tendsto.comp left
  have L1 : Tendsto (fun s => W s 1) atBot (𝓝 (burntPoint 1)) :=
    (continuous_apply 1).continuousAt.tendsto.comp left
  have bv : 0<burntPoint 0 := by change 0<zndVolume 0; linarith only [burntVolume_certified.1]
  have be : 1/20<burntPoint 1 := by change 1/20<zndTemperature 0; linarith only [burntTemperature_certified.1]
  intro t
  obtain ⟨u,hu⟩ := ((eventually_le_atBot t).and
    ((L0.eventually (Ioi_mem_nhds bv)).and (L1.eventually (Ioi_mem_nhds be)))).exists
  obtain ⟨ut,vu,eu⟩ := hu
  have allpos (r : ℝ) (ur : u≤r) : 0<W r 0 := by
    by_contra! bad
    obtain ⟨s,hs,zero,pos⟩ := first_zero cv ur vu bad
    have therm := energy_until a ode species hs.1.le eu.le (fun w hw => pos w ⟨hw.1.le,hw.2⟩)
    apply no_touch s _ zero (lt_of_lt_of_le (by norm_num) therm)
    filter_upwards [(nhdsWithin_le_nhds : 𝓝[<] s ≤ 𝓝 s) (Ioi_mem_nhds hs.1), self_mem_nhdsWithin] with w h1 h2
    exact pos w ⟨(show u<w from h1).le,h2⟩
  exact ⟨allpos t ut,energy_until a ode species ut eu.le (fun w hw => allpos w hw.1.le)⟩
end HopfSpec.ProfilePhysical

