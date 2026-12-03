import TailArc664Data
namespace HopfSpec.TailArc664
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem vs14_1 : ∀ m : Fin 9, vsq 14 1 0 m=sq (fv 14 1 0) m := by decide +kernel
theorem vi14_1 : initialCheck physical (table 14 1) 16 64=true := by decide +kernel
theorem di14_1 : ∀ j,dirInitialCheck (table 14 1) (dir 14 1 j)=true := by decide +kernel
private theorem e14_1_0 : ∀ m : Fin 9,vsq 14 1 1 m=dsq (fv 14 1 0) (fv 14 1 1) m := by decide +kernel
private theorem e14_1_1 : ∀ m : Fin 9,vsq 14 1 2 m=dsq (fv 14 1 0) (fv 14 1 2) m := by decide +kernel
private theorem e14_1_2 : ∀ m : Fin 9,vsq 14 1 3 m=dsq (fv 14 1 0) (fv 14 1 3) m := by decide +kernel
private theorem e14_1_3 : ∀ m : Fin 9,vsq 14 1 4 m=dsq (fv 14 1 0) (fv 14 1 4) m := by decide +kernel
theorem ds14_1 (j : Fin 4) : ∀ m : Fin 9, vsq 14 1 (j.val+1) m=dsq (fv 14 1 0) (fv 14 1 (j.val+1)) m := by
  fin_cases j
  · exact e14_1_0
  · exact e14_1_1
  · exact e14_1_2
  · exact e14_1_3
theorem v14_1_0 : vc 14 1 0=true ∧ ∀ j,tangent 14 1 j 0=true := by decide +kernel
theorem v14_1_1 : vc 14 1 1=true ∧ ∀ j,tangent 14 1 j 1=true := by decide +kernel
theorem v14_1_2 : vc 14 1 2=true ∧ ∀ j,tangent 14 1 j 2=true := by decide +kernel
theorem v14_1_3 : vc 14 1 3=true ∧ ∀ j,tangent 14 1 j 3=true := by decide +kernel
theorem v14_1_4 : vc 14 1 4=true ∧ ∀ j,tangent 14 1 j 4=true := by decide +kernel
theorem v14_1_5 : vc 14 1 5=true ∧ ∀ j,tangent 14 1 j 5=true := by decide +kernel
end HopfSpec.TailArc664
