import HopfSpec.Model
import HopfSpec.ODEMesh
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.FinCases

noncomputable section
open Set Filter
open scoped Topology
namespace HopfSpec

/-- Reduced coordinates (specific volume, internal energy, fuel, diffusive fuel flux). -/
abbrev ProfilePoint := Fin 4 → ℝ
def liftProfilePoint (w : ProfilePoint) : State :=
  ![w 0,1-w 0,w 1+(1-w 0)^2/2,w 2]
private def liftSlope (w v : ProfilePoint) : State :=
  ![v 0,-v 0,v 1+(1-w 0)*(-v 0),v 2]
private def velocitySlope (w : ProfilePoint) : ℝ :=
  w 0*(pressure (liftProfilePoint w)-gammaG*freshEnergy-(1-w 0))/diffusivity
private def energySlope (w : ProfilePoint) : ℝ :=
  (w 0*(freshEnergy+heat-(liftProfilePoint w) 2+pressure (liftProfilePoint w)*(1-w 0)
      -heat*(w 2+w 3))-diffusivity*(1-w 0)*velocitySlope w)/diffusivity
private def fuelSlope (w : ProfilePoint) : ℝ := (w 0)^2*w 3/diffusivity

/-- Solved from the stationary mass, momentum, total energy and species fluxes. -/
def profileField (a : ℝ) (w : ProfilePoint) : ProfilePoint :=
  ![-velocitySlope w,energySlope w,fuelSlope w,consumption a (liftProfilePoint w)-fuelSlope w]

/-- Energy component printed in arXiv:1311.6417, Eq. (3.7b), specialized
to the constants and coordinates of the frozen model. -/
def preprintEnergySlope (w : ProfilePoint) : ℝ :=
  -(w 0)/diffusivity * ((w 0-1)^2/2 + (w 1-freshEnergy) +
    gammaG*freshEnergy*(w 0-1) + heat*(w 3+w 2-1))

/-- Comparison after expanding the frozen PDE fluxes. The discrepancy is
strictly positive for positive specific volume different from one. -/
theorem profileEnergy_preprint_difference (a : ℝ) (w : ProfilePoint) :
    profileField a w 1 - preprintEnergySlope w = w 0*(w 0-1)^2/diffusivity := by
  change energySlope w - preprintEnergySlope w = _
  unfold energySlope velocitySlope preprintEnergySlope
  change (w 0*(freshEnergy+heat-(w 1+(1-w 0)^2/2)+pressure (liftProfilePoint w)*(1-w 0)
    -heat*(w 2+w 3))-diffusivity*(1-w 0)*(w 0*(pressure (liftProfilePoint w)-
    gammaG*freshEnergy-(1-w 0))/diffusivity))/diffusivity - _ = _
  generalize pressure (liftProfilePoint w) = P
  norm_num only [diffusivity]
  ring

theorem profileEnergy_preprint_lt (a : ℝ) {w : ProfilePoint} (hτ : 0 < w 0) (hne : w 0 ≠ 1) :
    preprintEnergySlope w < profileField a w 1 := by
  apply sub_pos.mp
  rw [profileEnergy_preprint_difference]
  exact div_pos (mul_pos hτ (sq_pos_of_ne_zero (sub_ne_zero.mpr hne))) (by norm_num [diffusivity])

theorem profileField_flux (a : ℝ) {w : ProfilePoint} (hτ : 0 < w 0) :
    movingFlux (liftProfilePoint w) (liftSlope w (profileField a w)) =
      ![1,-gammaG*freshEnergy,freshEnergy+heat*(1-(w 2+w 3)),w 2+w 3] := by
  have hν : diffusivity ≠ 0 := by norm_num [diffusivity]
  funext i
  fin_cases i
  · change 0 - -(1-w 0) + w 0 = 1
    ring
  · change diffusivity*(-(-velocitySlope w))/w 0-pressure (liftProfilePoint w)+(1-w 0) = _
    unfold velocitySlope
    field_simp [hτ.ne',hν]
    ring
  · change (diffusivity*(1-w 0)*(-(-velocitySlope w)) +
      diffusivity*((energySlope w+(1-w 0)*(-(-velocitySlope w)))-(1-w 0)*(-(-velocitySlope w))))/w 0
      -pressure (liftProfilePoint w)*(1-w 0)+(liftProfilePoint w) 2 = freshEnergy+heat*(1-(w 2+w 3))
    unfold energySlope
    field_simp [hτ.ne',hν]
    ring
  · change diffusivity*fuelSlope w/(w 0)^2-0+w 2 = w 2+w 3
    unfold fuelSlope
    field_simp [hτ.ne',hν]
    ring

private theorem liftProfile_derivative {w : ℝ → ProfilePoint} {v : ProfilePoint} {x : ℝ}
    (h : HasDerivAt w v x) :
    HasDerivAt (fun t => liftProfilePoint (w t)) (liftSlope (w x) v) x := by
  have hc := hasDerivAt_pi.mp h
  have hu := (hc 0).const_sub 1
  apply hasDerivAt_pi.mpr
  intro i
  fin_cases i
  · exact hc 0
  · exact hu
  · convert (hc 1).add ((hu.pow 2).div_const 2) using 1
    change v 1 + (1-w x 0)*(-v 0) = _
    ring
  · exact hc 2

/-- A solution of the reduced IVP solves the original stationary PDE on
the interior of the certified interval, wherever its specific volume is positive. -/
theorem profileField_stationary {a l r x : ℝ} {w : ℝ → ProfilePoint}
    (h : solvesOn (fun _ => profileField a) w l r)
    (hτ : ∀ t ∈ Ioo l r, 0 < w t 0) (hx : x ∈ Ioo l r) :
    rhs a (fun t => liftProfilePoint (w t)) x = 0 := by
  have hw t (ht : t ∈ Ioo l r) : HasDerivAt w (profileField a (w t)) t :=
    (h t (Ioo_subset_Icc_self ht)).hasDerivAt (Icc_mem_nhds ht.1 ht.2)
  let zflux := fun t => w t 2+w t 3
  let p := fun t => liftProfilePoint (w t)
  have heq : (fun t => movingFlux (p t) (deriv p t)) =ᶠ[𝓝 x]
      (fun t => ![(1:ℝ),-gammaG*freshEnergy,freshEnergy+heat*(1-zflux t),zflux t]) := by
    filter_upwards [Ioo_mem_nhds hx.1 hx.2] with t ht
    rw [show deriv p t = _ from (liftProfile_derivative (hw t ht)).deriv]
    exact profileField_flux a (hτ t ht)
  have hc := hasDerivAt_pi.mp (hw x hx)
  have hz : HasDerivAt zflux (consumption a (p x)) x := by
    convert (hc 2).add (hc 3) using 1
    change consumption a (p x) = fuelSlope (w x) + (consumption a (p x)-fuelSlope (w x))
    ring
  have hd : HasDerivAt
      (fun t => ![(1:ℝ),-gammaG*freshEnergy,freshEnergy+heat*(1-zflux t),zflux t])
      (-source a (p x)) x := by
    apply hasDerivAt_pi.mpr
    intro i
    fin_cases i
    · simpa [source] using hasDerivAt_const x (1:ℝ)
    · simpa [source] using hasDerivAt_const x (-gammaG*freshEnergy)
    · convert (((hz.const_sub 1).const_mul heat).const_add freshEnergy) using 1
      change -(heat*consumption a (p x)) = heat*(-consumption a (p x))
      ring
    · simpa [source] using hz
  change deriv (fun t => movingFlux (p t) (deriv p t)) x + source a (p x) = 0
  rw [heq.deriv_eq,hd.deriv,neg_add_cancel]

/-- Positivity of the exact specific volume can be checked on the approximant
by reserving the certified error radius. -/
theorem profileField_stationary_of_enclosure {a l r x : ℝ} {w p : ℝ → ProfilePoint}
    {err : ℝ → ℝ} (hs : solvesOn (fun _ => profileField a) w l r)
    (he : ∀ t ∈ Ioo l r, dist (w t) (p t) ≤ err t)
    (hmargin : ∀ t ∈ Ioo l r, err t < p t 0) (hx : x ∈ Ioo l r) :
    rhs a (fun t => liftProfilePoint (w t)) x = 0 := by
  apply profileField_stationary hs _ hx
  intro t ht
  have h := (dist_le_pi_dist (w t) (p t) 0).trans (he t ht)
  rw [Real.dist_eq, abs_sub_le_iff] at h
  linarith only [h.2,hmargin t ht]

/-- One state direction and one activation-parameter direction. The derivative
is taken on the joint parameter/state space, so it includes the calibrated rate. -/
abbrev ProfileJet := ProfilePoint × (ProfilePoint × ProfilePoint)
def profileJetField (a : ℝ) (s : ProfileJet) : ProfileJet :=
  let J := fderiv ℝ (Function.uncurry profileField) (a,s.1)
  (profileField a s.1,J (0,s.2.1),J (1,s.2.2))

theorem profileDirectionalDerivative {a da : ℝ} {w v : ProfilePoint}
    (h : DifferentiableAt ℝ (Function.uncurry profileField) (a,w)) :
    HasDerivAt (fun t : ℝ => profileField (a+t*da) (w+t • v))
      ((fderiv ℝ (Function.uncurry profileField) (a,w)) (da,v)) 0 := by
  have hp : HasDerivAt (fun t : ℝ => a+t*da) da 0 := by
    simpa using (((hasDerivAt_id (0:ℝ)).mul_const da).const_add a)
  have hw : HasDerivAt (fun t : ℝ => w+t • v) v 0 := by
    simpa using (((hasDerivAt_id (0:ℝ)).smul_const v).const_add w)
  exact h.hasFDerivAt.comp_hasDerivAt_of_eq 0 (hp.prodMk hw) (by simp)

theorem profileJet_mesh_exists {a : ℝ} (T : ℕ → ℝ) (p dp : ℕ → ℝ → ProfileJet)
    (q : ℕ → StepBudget) (jump : ℕ → ℚ) {s₀ : ProfileJet} (N : ℕ)
    (start : dist s₀ (p 0 (T 0)) ≤ ((q 0).entry:ℝ))
    (steps : ∀ i < N, stepCheck (q i) = true ∧
      StepData (fun _ => profileJetField a) (p i) (dp i) (T i) (T (i+1)) (q i))
    (joins : ∀ i, i+1 < N → jointCheck (q i).exitRadius (jump i) (q (i+1)).entry = true ∧
      dist (p i (T (i+1))) (p (i+1) (T (i+1))) ≤ (jump i:ℝ)) :
    ∃ s, s (T 0) = s₀ ∧ solvesOn (fun _ => profileJetField a) s (T 0) (T N) ∧
      ∀ i < N, ∀ t ∈ Icc (T i) (T (i+1)), dist (s t) (p i t) ≤ ((q i).exitRadius:ℝ) :=
  certifiedMesh_exists T p dp q jump N start steps joins

/-- Smoothness is required wherever the certified trajectory may lie.
The two directions then differentiate the actual calibrated field. -/
theorem profileJet_mesh_with_directions {a : ℝ} (T : ℕ → ℝ) (p dp : ℕ → ℝ → ProfileJet)
    (q : ℕ → StepBudget) (jump : ℕ → ℚ) {s₀ : ProfileJet} (N : ℕ)
    (start : dist s₀ (p 0 (T 0)) ≤ ((q 0).entry:ℝ))
    (steps : ∀ i < N, stepCheck (q i) = true ∧
      StepData (fun _ => profileJetField a) (p i) (dp i) (T i) (T (i+1)) (q i))
    (joins : ∀ i, i+1 < N → jointCheck (q i).exitRadius (jump i) (q (i+1)).entry = true ∧
      dist (p i (T (i+1))) (p (i+1) (T (i+1))) ≤ (jump i:ℝ))
    (smooth : ∀ i < N, ∀ t ∈ Icc (T i) (T (i+1)), ∀ v : ProfileJet,
      dist v (p i t) ≤ ((q i).exitRadius:ℝ) →
      DifferentiableAt ℝ (Function.uncurry profileField) (a,v.1)) :
    ∃ s : ℝ → ProfileJet, s (T 0) = s₀ ∧
      solvesOn (fun _ => profileJetField a) s (T 0) (T N) ∧
      solvesOn (fun _ => profileField a) (fun t => (s t).1) (T 0) (T N) ∧
      ∀ i < N, ∀ t ∈ Icc (T i) (T (i+1)),
        dist (s t) (p i t) ≤ ((q i).exitRadius:ℝ) ∧
        HasDerivAt (fun h : ℝ => profileField a ((s t).1 + h • (s t).2.1))
          (profileJetField a (s t)).2.1 0 ∧
        HasDerivAt (fun h : ℝ => profileField (a+h) ((s t).1 + h • (s t).2.2))
          (profileJetField a (s t)).2.2 0 := by
  obtain ⟨s,h₀,hs,he⟩ := profileJet_mesh_exists T p dp q jump N start steps joins
  refine ⟨s,h₀,hs,?_,?_⟩
  · intro t ht
    exact (ContinuousLinearMap.fst ℝ ProfilePoint (ProfilePoint × ProfilePoint)).hasFDerivAt.comp_hasDerivWithinAt t (hs t ht)
  · intro i hi t ht
    have bound := he i hi t ht
    have hd := smooth i hi t ht (s t) bound
    refine ⟨bound,?_,?_⟩
    · simpa only [mul_zero,add_zero] using
        (profileDirectionalDerivative (da := 0) (v := (s t).2.1) hd)
    · simpa only [mul_one] using
        (profileDirectionalDerivative (da := 1) (v := (s t).2.2) hd)

end HopfSpec
