import QuadraticBilinear

noncomputable section
open scoped BigOperators
open private unitBox in HopfSpec.BurntTightInputs.volume_ok
namespace HopfSpec.QuadraticField

def qCoeff : Fin 4 → Fin 4 → Fin 4 → ℝ
  | 0,0,0 => -20
  | 1,0,0 => 20*gasCoeff
  | 1,0,1 => -20
  | 1,0,2 => -20*heat
  | 1,0,3 => -20*heat
  | 2,0,3 => fluxCoeff
  | 3,0,3 => -fluxCoeff
  | 3,1,2 => chemCoeff
  | _,_,_ => 0

def qNumerator : Fin 4 → Fin 4 → Fin 4 → ℤ
  | 0,0,0 => -20000000000000000
  | 1,0,0 => -12568560715448350
  | 1,0,1 => -20000000000000000
  | 1,0,2 => -12400000000000000
  | 1,0,3 => -12400000000000000
  | 2,0,3 => 10240852379402200
  | 3,0,3 => -10240852379402200
  | 3,1,2 => 1740163059514924
  | _,_,_ => 0

def qCoeffApprox (r i j : Fin 4) : ℚ := (qNumerator r i j:ℚ)/10^15

theorem Q_eq_sum (x y : ProfilePoint) (r : Fin 4) :
    Q x y r = ∑ i,∑ j,qCoeff r i j*x i*y j := by
  fin_cases r <;> simp [Q,qCoeff,Fin.sum_univ_four] <;> ring

theorem qCoeff_error (r i j : Fin 4) :
    |qCoeff r i j-(qCoeffApprox r i j:ℝ)| ≤ 1/10^13 := by
  let V := zndVolume 0
  have boxL : (256021309485055003498814297118:ℝ)/10^30 ≤ V := by
    have h := BurntTightInputs.volume_ok.1
    norm_num [BurntTightInputs.vol,unitBox,V] at h ⊢
    exact h
  have boxU : V ≤ (256021309485055003498814297119:ℝ)/10^30 := by
    have h := BurntTightInputs.volume_ok.2
    norm_num [BurntTightInputs.vol,unitBox,V] at h ⊢
    exact h
  have gas : |qCoeff 1 0 0-(qCoeffApprox 1 0 0:ℝ)|≤1/10^13 := by
    rw [abs_le]; dsimp [qCoeff,qCoeffApprox,qNumerator,gasCoeff,gammaG,freshEnergy]
    dsimp [V] at boxL boxU
    push_cast
    constructor <;> linarith only [boxL,boxU]
  have flux : |qCoeff 2 0 3-(qCoeffApprox 2 0 3:ℝ)|≤1/10^13 := by
    rw [abs_le]; dsimp [qCoeff,qCoeffApprox,qNumerator,fluxCoeff]
    dsimp [V] at boxL boxU
    push_cast
    constructor <;> linarith only [boxL,boxU]
  have negflux : |qCoeff 3 0 3-(qCoeffApprox 3 0 3:ℝ)|≤1/10^13 := by
    rw [abs_le]; dsimp [qCoeff,qCoeffApprox,qNumerator,fluxCoeff]
    dsimp [V] at boxL boxU
    push_cast
    constructor <;> linarith only [boxL,boxU]
  have chem : |qCoeff 3 1 2-(qCoeffApprox 3 1 2:ℝ)|≤1/10^13 := chemApprox_error.trans (by norm_num)
  fin_cases r <;> fin_cases i <;> fin_cases j <;> first
    | exact gas
    | exact flux
    | exact negflux
    | exact chem
    | norm_num [qCoeff,qCoeffApprox,qNumerator,heat]

#print axioms Q_eq_sum
#print axioms qCoeff_error
end HopfSpec.QuadraticField
