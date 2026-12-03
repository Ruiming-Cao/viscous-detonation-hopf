import Round2yGas
import Round2yVolumeZero
import Round2yLift
import Round2yFlux
import Round2rFront

noncomputable section
open Set Filter
open scoped Topology
namespace HopfSpec.ProfilePhysical

theorem connector {a : ℝ} (ha : 0<a) {W : ℝ → ProfilePoint}
    (ode : ∀ t, HasDerivAt W (profileField a (W t)) t)
    (left : Tendsto W atBot (𝓝 burntPoint)) (right : Tendsto W atTop (𝓝 freshPoint)) :
    isProfile a (fun t => liftProfilePoint (W t)) ∧
    (∀ t, 0<W t 0 ∧ 1/20≤W t 1 ∧ 0≤W t 2 ∧ 0≤W t 3 ∧ W t 2+W t 3≤1) ∧
    Monotone (fun t => W t 2) ∧ Monotone (fun t => W t 2+W t 3) := by
  obtain ⟨sp,mz,mn⟩ := SpeciesMax.physical ha.le ode left right
  have gas := gas_bounds_of_no_touch ode left (fun t => (sp t).2.2)
    (fun _ h z e => MixedReport.no_first_volume_zero ode h z e)
  exact ⟨SpeciesMax.lift_profile ha ode left right (fun t => (gas t).1)
    (fun t => lt_of_lt_of_le (by norm_num) (gas t).2),
    fun t => ⟨(gas t).1,(gas t).2,sp t⟩,mz,mn⟩

theorem matched_profile (matched : MixedReport.HasMatchedOrbit) :
    ∃ W : ℝ → ProfilePoint, isProfile leftParam (fun t => liftProfilePoint (W t)) ∧
      (∀ t, 0<W t 0 ∧ 1/20≤W t 1 ∧ 0≤W t 2 ∧ 0≤W t 3 ∧ W t 2+W t 3≤1) ∧
      Monotone (fun t => W t 2) ∧ Monotone (fun t => W t 2+W t 3) ∧
      W 0 0=marker ∧ deriv (fun x => W x 0) 0∈Icc (3:ℝ) 4 ∧ (∀ x>0, marker<W x 0) ∧
      isFront (fun _ x => liftProfilePoint (W x)) id ∧
      ∀ t, frontSpeed (fun _ x => liftProfilePoint (W x)) id t=1 := by
  obtain ⟨W,ode,left,right,phase,slope,last,front,speed⟩ := MixedReport.matched_front matched
  obtain ⟨profile,gas,mz,mn⟩ := connector (by norm_num [leftParam]) ode left right
  exact ⟨W,profile,gas,mz,mn,phase,slope,last,front,speed⟩
end HopfSpec.ProfilePhysical
