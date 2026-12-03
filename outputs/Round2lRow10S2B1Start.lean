import Round2lFastData
namespace HopfSpec.Round2lArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem cs10_2_1 : ∀ m : Fin 17,square 10 2 1 0 m=sq (fc 10 2 1) m := by decide +kernel
theorem vs10_2_1 : ∀ m : Fin 13,vsq 10 2 1 0 m=sq (fv 10 2 1 0) m := by decide +kernel
private theorem e10_2_1_0 : ∀ m : Fin 13,vsq 10 2 1 1 m=dsq (fv 10 2 1 0) (fv 10 2 1 1) m := by decide +kernel
private theorem e10_2_1_1 : ∀ m : Fin 13,vsq 10 2 1 2 m=dsq (fv 10 2 1 0) (fv 10 2 1 2) m := by decide +kernel
private theorem e10_2_1_2 : ∀ m : Fin 13,vsq 10 2 1 3 m=dsq (fv 10 2 1 0) (fv 10 2 1 3) m := by decide +kernel
private theorem e10_2_1_3 : ∀ m : Fin 13,vsq 10 2 1 4 m=dsq (fv 10 2 1 0) (fv 10 2 1 4) m := by decide +kernel
theorem ds10_2_1 (j:Fin 4) : ∀ m : Fin 13,vsq 10 2 1 (j.val+1) m=dsq (fv 10 2 1 0) (fv 10 2 1 (j.val+1)) m := by
  fin_cases j
  · exact e10_2_1_0
  · exact e10_2_1_1
  · exact e10_2_1_2
  · exact e10_2_1_3
theorem ci10_2_1 : initialCheck physical (cTable 10 2 1) 16 64=true := by decide +kernel
theorem vi10_2_1 : initialCheck physical (table 10 2 1) 16 64=true := by decide +kernel
theorem di10_2_1 : ∀ j,dirInitialCheck (table 10 2 1) (dir 10 2 1 j)=true := by decide +kernel
theorem c10_2_1_0 : cc 10 2 1 0=true := by decide +kernel
theorem v10_2_1_0 : vc 10 2 1 0=true ∧ ∀ j,tangent 10 2 1 j 0=true := by decide +kernel
theorem c10_2_1_1 : cc 10 2 1 1=true := by decide +kernel
theorem v10_2_1_1 : vc 10 2 1 1=true ∧ ∀ j,tangent 10 2 1 j 1=true := by decide +kernel
theorem c10_2_1_2 : cc 10 2 1 2=true := by decide +kernel
theorem v10_2_1_2 : vc 10 2 1 2=true ∧ ∀ j,tangent 10 2 1 j 2=true := by decide +kernel
theorem c10_2_1_3 : cc 10 2 1 3=true := by decide +kernel
theorem v10_2_1_3 : vc 10 2 1 3=true ∧ ∀ j,tangent 10 2 1 j 3=true := by decide +kernel
theorem c10_2_1_4 : cc 10 2 1 4=true := by decide +kernel
theorem v10_2_1_4 : vc 10 2 1 4=true ∧ ∀ j,tangent 10 2 1 j 4=true := by decide +kernel
theorem c10_2_1_5 : cc 10 2 1 5=true := by decide +kernel
theorem v10_2_1_5 : vc 10 2 1 5=true ∧ ∀ j,tangent 10 2 1 j 5=true := by decide +kernel
end HopfSpec.Round2lArc
