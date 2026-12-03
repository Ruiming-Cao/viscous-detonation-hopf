import TailArc623Data
namespace HopfSpec.TailArc623
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem vs15_1 : ∀ m : Fin 9, vsq 15 1 0 m=sq (fv 15 1 0) m := by decide +kernel
theorem vi15_1 : initialCheck physical (table 15 1) 16 64=true := by decide +kernel
theorem di15_1 : ∀ j,dirInitialCheck (table 15 1) (dir 15 1 j)=true := by decide +kernel
private theorem e15_1_0 : ∀ m : Fin 9,vsq 15 1 1 m=dsq (fv 15 1 0) (fv 15 1 1) m := by decide +kernel
private theorem e15_1_1 : ∀ m : Fin 9,vsq 15 1 2 m=dsq (fv 15 1 0) (fv 15 1 2) m := by decide +kernel
private theorem e15_1_2 : ∀ m : Fin 9,vsq 15 1 3 m=dsq (fv 15 1 0) (fv 15 1 3) m := by decide +kernel
private theorem e15_1_3 : ∀ m : Fin 9,vsq 15 1 4 m=dsq (fv 15 1 0) (fv 15 1 4) m := by decide +kernel
theorem ds15_1 (j : Fin 4) : ∀ m : Fin 9, vsq 15 1 (j.val+1) m=dsq (fv 15 1 0) (fv 15 1 (j.val+1)) m := by
  fin_cases j
  · exact e15_1_0
  · exact e15_1_1
  · exact e15_1_2
  · exact e15_1_3
theorem v15_1_0 : vc 15 1 0=true ∧ ∀ j,tangent 15 1 j 0=true := by decide +kernel
theorem v15_1_1 : vc 15 1 1=true ∧ ∀ j,tangent 15 1 j 1=true := by decide +kernel
theorem v15_1_2 : vc 15 1 2=true ∧ ∀ j,tangent 15 1 j 2=true := by decide +kernel
theorem v15_1_3 : vc 15 1 3=true ∧ ∀ j,tangent 15 1 j 3=true := by decide +kernel
theorem v15_1_4 : vc 15 1 4=true ∧ ∀ j,tangent 15 1 j 4=true := by decide +kernel
theorem v15_1_5 : vc 15 1 5=true ∧ ∀ j,tangent 15 1 j 5=true := by decide +kernel
end HopfSpec.TailArc623
