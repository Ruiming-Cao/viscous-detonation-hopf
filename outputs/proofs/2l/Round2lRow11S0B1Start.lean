import Round2lFastData
namespace HopfSpec.Round2lArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem cs11_0_1 : ∀ m : Fin 17,square 11 0 1 0 m=sq (fc 11 0 1) m := by decide +kernel
theorem vs11_0_1 : ∀ m : Fin 13,vsq 11 0 1 0 m=sq (fv 11 0 1 0) m := by decide +kernel
private theorem e11_0_1_0 : ∀ m : Fin 13,vsq 11 0 1 1 m=dsq (fv 11 0 1 0) (fv 11 0 1 1) m := by decide +kernel
private theorem e11_0_1_1 : ∀ m : Fin 13,vsq 11 0 1 2 m=dsq (fv 11 0 1 0) (fv 11 0 1 2) m := by decide +kernel
private theorem e11_0_1_2 : ∀ m : Fin 13,vsq 11 0 1 3 m=dsq (fv 11 0 1 0) (fv 11 0 1 3) m := by decide +kernel
private theorem e11_0_1_3 : ∀ m : Fin 13,vsq 11 0 1 4 m=dsq (fv 11 0 1 0) (fv 11 0 1 4) m := by decide +kernel
theorem ds11_0_1 (j:Fin 4) : ∀ m : Fin 13,vsq 11 0 1 (j.val+1) m=dsq (fv 11 0 1 0) (fv 11 0 1 (j.val+1)) m := by
  fin_cases j
  · exact e11_0_1_0
  · exact e11_0_1_1
  · exact e11_0_1_2
  · exact e11_0_1_3
theorem ci11_0_1 : initialCheck physical (cTable 11 0 1) 16 64=true := by decide +kernel
theorem vi11_0_1 : initialCheck physical (table 11 0 1) 16 64=true := by decide +kernel
theorem di11_0_1 : ∀ j,dirInitialCheck (table 11 0 1) (dir 11 0 1 j)=true := by decide +kernel
theorem c11_0_1_0 : cc 11 0 1 0=true := by decide +kernel
theorem v11_0_1_0 : vc 11 0 1 0=true ∧ ∀ j,tangent 11 0 1 j 0=true := by decide +kernel
theorem c11_0_1_1 : cc 11 0 1 1=true := by decide +kernel
theorem v11_0_1_1 : vc 11 0 1 1=true ∧ ∀ j,tangent 11 0 1 j 1=true := by decide +kernel
theorem c11_0_1_2 : cc 11 0 1 2=true := by decide +kernel
theorem v11_0_1_2 : vc 11 0 1 2=true ∧ ∀ j,tangent 11 0 1 j 2=true := by decide +kernel
theorem c11_0_1_3 : cc 11 0 1 3=true := by decide +kernel
theorem v11_0_1_3 : vc 11 0 1 3=true ∧ ∀ j,tangent 11 0 1 j 3=true := by decide +kernel
theorem c11_0_1_4 : cc 11 0 1 4=true := by decide +kernel
theorem v11_0_1_4 : vc 11 0 1 4=true ∧ ∀ j,tangent 11 0 1 j 4=true := by decide +kernel
theorem c11_0_1_5 : cc 11 0 1 5=true := by decide +kernel
theorem v11_0_1_5 : vc 11 0 1 5=true ∧ ∀ j,tangent 11 0 1 j 5=true := by decide +kernel
end HopfSpec.Round2lArc
