import TailArc652Data
namespace HopfSpec.TailArc652
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem vs11_0 : ∀ m : Fin 9, vsq 11 0 0 m=sq (fv 11 0 0) m := by decide +kernel
theorem vi11_0 : initialCheck physical (table 11 0) 16 64=true := by decide +kernel
theorem di11_0 : ∀ j,dirInitialCheck (table 11 0) (dir 11 0 j)=true := by decide +kernel
private theorem e11_0_0 : ∀ m : Fin 9,vsq 11 0 1 m=dsq (fv 11 0 0) (fv 11 0 1) m := by decide +kernel
private theorem e11_0_1 : ∀ m : Fin 9,vsq 11 0 2 m=dsq (fv 11 0 0) (fv 11 0 2) m := by decide +kernel
private theorem e11_0_2 : ∀ m : Fin 9,vsq 11 0 3 m=dsq (fv 11 0 0) (fv 11 0 3) m := by decide +kernel
private theorem e11_0_3 : ∀ m : Fin 9,vsq 11 0 4 m=dsq (fv 11 0 0) (fv 11 0 4) m := by decide +kernel
theorem ds11_0 (j : Fin 4) : ∀ m : Fin 9, vsq 11 0 (j.val+1) m=dsq (fv 11 0 0) (fv 11 0 (j.val+1)) m := by
  fin_cases j
  · exact e11_0_0
  · exact e11_0_1
  · exact e11_0_2
  · exact e11_0_3
theorem v11_0_0 : vc 11 0 0=true ∧ ∀ j,tangent 11 0 j 0=true := by decide +kernel
theorem v11_0_1 : vc 11 0 1=true ∧ ∀ j,tangent 11 0 j 1=true := by decide +kernel
theorem v11_0_2 : vc 11 0 2=true ∧ ∀ j,tangent 11 0 j 2=true := by decide +kernel
theorem v11_0_3 : vc 11 0 3=true ∧ ∀ j,tangent 11 0 j 3=true := by decide +kernel
theorem v11_0_4 : vc 11 0 4=true ∧ ∀ j,tangent 11 0 j 4=true := by decide +kernel
theorem v11_0_5 : vc 11 0 5=true ∧ ∀ j,tangent 11 0 j 5=true := by decide +kernel
end HopfSpec.TailArc652
