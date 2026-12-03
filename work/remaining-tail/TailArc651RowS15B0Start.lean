import TailArc651Data
namespace HopfSpec.TailArc651
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem vs15_0 : ∀ m : Fin 9, vsq 15 0 0 m=sq (fv 15 0 0) m := by decide +kernel
theorem vi15_0 : initialCheck physical (table 15 0) 16 64=true := by decide +kernel
theorem di15_0 : ∀ j,dirInitialCheck (table 15 0) (dir 15 0 j)=true := by decide +kernel
private theorem e15_0_0 : ∀ m : Fin 9,vsq 15 0 1 m=dsq (fv 15 0 0) (fv 15 0 1) m := by decide +kernel
private theorem e15_0_1 : ∀ m : Fin 9,vsq 15 0 2 m=dsq (fv 15 0 0) (fv 15 0 2) m := by decide +kernel
private theorem e15_0_2 : ∀ m : Fin 9,vsq 15 0 3 m=dsq (fv 15 0 0) (fv 15 0 3) m := by decide +kernel
private theorem e15_0_3 : ∀ m : Fin 9,vsq 15 0 4 m=dsq (fv 15 0 0) (fv 15 0 4) m := by decide +kernel
theorem ds15_0 (j : Fin 4) : ∀ m : Fin 9, vsq 15 0 (j.val+1) m=dsq (fv 15 0 0) (fv 15 0 (j.val+1)) m := by
  fin_cases j
  · exact e15_0_0
  · exact e15_0_1
  · exact e15_0_2
  · exact e15_0_3
theorem v15_0_0 : vc 15 0 0=true ∧ ∀ j,tangent 15 0 j 0=true := by decide +kernel
theorem v15_0_1 : vc 15 0 1=true ∧ ∀ j,tangent 15 0 j 1=true := by decide +kernel
theorem v15_0_2 : vc 15 0 2=true ∧ ∀ j,tangent 15 0 j 2=true := by decide +kernel
theorem v15_0_3 : vc 15 0 3=true ∧ ∀ j,tangent 15 0 j 3=true := by decide +kernel
theorem v15_0_4 : vc 15 0 4=true ∧ ∀ j,tangent 15 0 j 4=true := by decide +kernel
theorem v15_0_5 : vc 15 0 5=true ∧ ∀ j,tangent 15 0 j 5=true := by decide +kernel
end HopfSpec.TailArc651
