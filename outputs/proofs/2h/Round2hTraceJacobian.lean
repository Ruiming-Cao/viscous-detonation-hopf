import Round2hTraceSum
import QuadraticMovingField
import QuadraticZeroSection

noncomputable section
open Set
namespace HopfSpec.Round2hTrace
open MovingChart MovingField
open private tightV from QuadraticZeroSection
def basis (j : Fin 4) : ProfilePoint := fun k => if k=j then 1 else 0
private def lo (j : Fin 4) := coefficientQ tangentCoeffs 18 0 (tangentColumn 0 j) 0 1
private def hi (j : Fin 4) := coefficientQ tangentCoeffs 18 0 (tangentColumn 0 j) 1 1

set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem zero_bounds :
    lo 0 ≤ (20*(1-2*(256021309485055003498814297119/10^30)+623/50000)
             -40*endpointQ tangentRows 0 0 0 1)/128 ∧
    (20*(1-2*(256021309485055003498814297118/10^30)+623/50000)
             -40*endpointQ tangentRows 0 0 0 0)/128 ≤ hi 0 := by decide +kernel
private theorem other_bounds : ∀ j : Fin 4, j≠0 →
    lo j ≤ (if j=1 then -1/32 else 0) ∧ (if j=1 then -1/32 else 0) ≤ hi j := by decide +kernel

/-- First-time scaled coefficient of the actual physical initial Jacobian.
    Covers all four initial directions in the first physical component, for
    every hot initial state in the last segment's stored volume interval. -/
theorem physical_first_row {x : ProfilePoint}
    (hx : x 0 ∈ Icc (endpointQ tangentRows 0 0 0 0:ℝ) (endpointQ tangentRows 0 0 0 1:ℝ))
    (hv : 0<volume x) (hg : 0<gap x) (j : Fin 4) :
    (fderiv ℝ baseField x (basis j) 0)/128 ∈ Icc
      (coefficientQ tangentCoeffs 18 0 (tangentColumn 0 j) 0 1:ℝ)
      (coefficientQ tangentCoeffs 18 0 (tangentColumn 0 j) 1 1:ℝ) := by
  rw [←tangent_physical hv hg]
  change (a00*basis j 0-4*basis j 1-20*(2*x 0*basis j 0))/128 ∈ Icc (lo j:ℝ) (hi j:ℝ)
  by_cases h : j=0
  · subst j
    have a := (Rat.cast_le (K:=ℝ)).mpr zero_bounds.1
    have b := (Rat.cast_le (K:=ℝ)).mpr zero_bounds.2
    push_cast at a b
    change (20*(1-2*zndVolume 0+gammaG*freshEnergy)*basis 0 0-4*basis 0 1-
              20*(2*x 0*basis 0 0))/128 ∈ _
    norm_num [basis,gammaG,freshEnergy,Set.mem_Icc] at *
    constructor <;> linarith only [a,b,hx.1,hx.2,tightV.1,tightV.2]
  · have a := (Rat.cast_le (K:=ℝ)).mpr (other_bounds j h).1
    have b := (Rat.cast_le (K:=ℝ)).mpr (other_bounds j h).2
    fin_cases j <;> norm_num [basis] at * <;> exact ⟨a,b⟩
#print axioms physical_first_row
end HopfSpec.Round2hTrace
