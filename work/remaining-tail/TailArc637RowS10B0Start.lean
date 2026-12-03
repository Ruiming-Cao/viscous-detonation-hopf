import TailArc637Data
namespace HopfSpec.TailArc637
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem vs10_0 : ∀ m : Fin 9, vsq 10 0 0 m=sq (fv 10 0 0) m := by decide +kernel
theorem vi10_0 : initialCheck physical (table 10 0) 16 64=true := by decide +kernel
theorem di10_0 : ∀ j,dirInitialCheck (table 10 0) (dir 10 0 j)=true := by decide +kernel
private theorem e10_0_0 : ∀ m : Fin 9,vsq 10 0 1 m=dsq (fv 10 0 0) (fv 10 0 1) m := by decide +kernel
private theorem e10_0_1 : ∀ m : Fin 9,vsq 10 0 2 m=dsq (fv 10 0 0) (fv 10 0 2) m := by decide +kernel
private theorem e10_0_2 : ∀ m : Fin 9,vsq 10 0 3 m=dsq (fv 10 0 0) (fv 10 0 3) m := by decide +kernel
private theorem e10_0_3 : ∀ m : Fin 9,vsq 10 0 4 m=dsq (fv 10 0 0) (fv 10 0 4) m := by decide +kernel
theorem ds10_0 (j : Fin 4) : ∀ m : Fin 9, vsq 10 0 (j.val+1) m=dsq (fv 10 0 0) (fv 10 0 (j.val+1)) m := by
  fin_cases j
  · exact e10_0_0
  · exact e10_0_1
  · exact e10_0_2
  · exact e10_0_3
theorem v10_0_0 : vc 10 0 0=true ∧ ∀ j,tangent 10 0 j 0=true := by decide +kernel
theorem v10_0_1 : vc 10 0 1=true ∧ ∀ j,tangent 10 0 j 1=true := by decide +kernel
theorem v10_0_2 : vc 10 0 2=true ∧ ∀ j,tangent 10 0 j 2=true := by decide +kernel
theorem v10_0_3 : vc 10 0 3=true ∧ ∀ j,tangent 10 0 j 3=true := by decide +kernel
theorem v10_0_4 : vc 10 0 4=true ∧ ∀ j,tangent 10 0 j 4=true := by decide +kernel
theorem v10_0_5 : vc 10 0 5=true ∧ ∀ j,tangent 10 0 j 5=true := by decide +kernel
end HopfSpec.TailArc637
