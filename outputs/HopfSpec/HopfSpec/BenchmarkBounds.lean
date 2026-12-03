import HopfSpec.StrongBranch
import HopfSpec.MatrixBounds
import HopfSpec.TaylorBounds

open Set
namespace HopfSpec

private def bounds (l u : ℚ) (h : l ≤ u) : QInterval := ⟨(l,u),h⟩
private theorem point_sound (q : ℚ) : encloses (NonemptyInterval.pure q) (q:ℝ) :=
  ⟨le_rfl, le_rfl⟩

private def volumeBox := bounds (25601/100000) (25603/100000) (by decide +kernel)
private def temperatureBox := bounds (968/1000) (969/1000) (by decide +kernel)

/-- A rational square-root certificate for the original smaller-root formula. -/
theorem burntVolume_certified : 25601/100000 ≤ zndVolume 0 ∧ zndVolume 0 ≤ 25603/100000 := by
  let d : ℚ := 6636243161/15625000000
  let rootBox := bounds (65170/100000) (65171/100000) (by decide +kernel)
  have hr := sqrtCheck_sound (I := NonemptyInterval.pure d) (J := rootBox)
    (by decide +kernel) (point_sound d)
  have h₁ : (65170:ℝ)/100000 ≤ Real.sqrt (d:ℝ) := by simpa [rootBox,bounds] using hr.1
  have h₂ : Real.sqrt (d:ℝ) ≤ (65171:ℝ)/100000 := by simpa [rootBox,bounds] using hr.2
  have he : zndVolume 0 = (151869/125000 - Real.sqrt (d:ℝ))/(11/5) := by
    norm_num [zndVolume,gammaG,freshEnergy,heat,d]
  rw [he]
  constructor
  · apply (le_div_iff₀ (by norm_num : (0:ℝ) < 11/5)).2
    linarith only [h₂]
  · apply (div_le_iff₀ (by norm_num : (0:ℝ) < 11/5)).2
    linarith only [h₁]

theorem burntTemperature_certified : 968/1000 ≤ zndTemperature 0 ∧ zndTemperature 0 ≤ 969/1000 := by
  have hv : encloses volumeBox (zndVolume 0) := by
    simpa [encloses,volumeBox,bounds] using burntVolume_certified
  let c : ℚ := 50623/50000
  have h := boxMul_sound (boxMul_sound hv (boxAdd_sound (point_sound c) (boxNeg_sound hv)))
    (point_sound 5)
  have ht := containedCheck_sound (J := temperatureBox) (by decide +kernel) h
  have he : zndTemperature 0 = (zndVolume 0 * ((c:ℝ) + -zndVolume 0)) * (5:ℝ) := by
    unfold zndTemperature gammaG freshEnergy c
    push_cast
    ring
  rw [he]
  simpa [temperatureBox,bounds,encloses] using ht

/-- Uniform in the whole prescribed parameter interval, at the inviscid burned endpoint. -/
theorem burntIgnition_certified {a : ℝ} (ha : a ∈ Icc leftParam rightParam) :
    1/32 ≤ ignition a (zndTemperature 0) ∧ ignition a (zndTemperature 0) ≤ 1/15 := by
  let paramBox := bounds (5/2) 3 (by decide +kernel)
  have ha' : encloses paramBox a := by simpa [encloses,paramBox,bounds,leftParam,rightParam] using ha
  have ht : encloses temperatureBox (zndTemperature 0) := by
    simpa [temperatureBox,bounds,encloses] using burntTemperature_certified
  have hgap := boxAdd_sound ht (boxNeg_sound (point_sound (83/1250)))
  let invGap := bounds (11/10) (10/9) (by decide +kernel)
  have hInv := reciprocalCheck_sound (J := invGap) (by decide +kernel) hgap
  have hexpArg := boxMul_sound (boxNeg_sound ha') hInv
  let result := bounds (1/32) (1/15) (by decide +kernel)
  have h := expCheck_sound (J := result) (m := 4) (n := 6) (by decide +kernel) hexpArg
  rw [ignition, if_pos (strongBranch_hot (z := 0) ⟨le_rfl,zero_le_one⟩)]
  simpa [result,bounds,encloses,ignitionTemp,div_eq_mul_inv,sub_eq_add_neg] using h

/-- Kernel-executed acceptance and rejection at the endpoints of the tests.
The matrix tests use signed, non-point intervals and a non-diagonal matrix. -/
theorem certificate_examples :
    let I := bounds (-1) 1 (by decide +kernel)
    let P := NonemptyInterval.pure (1:ℚ)
    let Z := NonemptyInterval.pure (0:ℚ)
    let B : Matrix (Fin 2) (Fin 2) QInterval := !![P, I; Z, P]
    let C : Matrix (Fin 2) (Fin 2) ℚ := !![1,0;0,1]
    let U : Matrix (Fin 2) (Fin 2) QInterval := !![P, bounds (-2) 2 (by decide +kernel); Z, P]
    let iM : Matrix (Fin 1) (Fin 1) QRectangle := fun _ _ => (Z,P)
    let negM : Matrix (Fin 1) (Fin 1) QRectangle := fun _ _ => (boxNeg P,Z)
    productCheck B B U = true ∧ productCheck B B B = false ∧
    complexProductCheck iM iM negM = true ∧ complexProductCheck iM iM iM = false ∧
    rowErrorCheck B C 1 = true ∧ rowErrorCheck B C (1/2) = false ∧
    taylorCheck 2 3 (1/2) (3/16) = true ∧ taylorCheck 2 3 (1/2) (1/8) = false ∧
    reciprocalCheck I I = false ∧ expCheck P P 0 6 = false ∧
    expCheck P P 4 0 = false ∧ expCheck P P 1 6 = false := by decide +kernel

end HopfSpec
