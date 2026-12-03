import Round2lFastData
namespace HopfSpec.Round2lArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem cs8_2_0 : ∀ m : Fin 17,square 8 2 0 0 m=sq (fc 8 2 0) m := by decide +kernel
theorem vs8_2_0 : ∀ m : Fin 13,vsq 8 2 0 0 m=sq (fv 8 2 0 0) m := by decide +kernel
private theorem e8_2_0_0 : ∀ m : Fin 13,vsq 8 2 0 1 m=dsq (fv 8 2 0 0) (fv 8 2 0 1) m := by decide +kernel
private theorem e8_2_0_1 : ∀ m : Fin 13,vsq 8 2 0 2 m=dsq (fv 8 2 0 0) (fv 8 2 0 2) m := by decide +kernel
private theorem e8_2_0_2 : ∀ m : Fin 13,vsq 8 2 0 3 m=dsq (fv 8 2 0 0) (fv 8 2 0 3) m := by decide +kernel
private theorem e8_2_0_3 : ∀ m : Fin 13,vsq 8 2 0 4 m=dsq (fv 8 2 0 0) (fv 8 2 0 4) m := by decide +kernel
theorem ds8_2_0 (j:Fin 4) : ∀ m : Fin 13,vsq 8 2 0 (j.val+1) m=dsq (fv 8 2 0 0) (fv 8 2 0 (j.val+1)) m := by
  fin_cases j
  · exact e8_2_0_0
  · exact e8_2_0_1
  · exact e8_2_0_2
  · exact e8_2_0_3
theorem ci8_2_0 : initialCheck physical (cTable 8 2 0) 16 64=true := by decide +kernel
theorem vi8_2_0 : initialCheck physical (table 8 2 0) 16 64=true := by decide +kernel
theorem di8_2_0 : ∀ j,dirInitialCheck (table 8 2 0) (dir 8 2 0 j)=true := by decide +kernel
theorem c8_2_0_0 : cc 8 2 0 0=true := by decide +kernel
theorem v8_2_0_0 : vc 8 2 0 0=true ∧ ∀ j,tangent 8 2 0 j 0=true := by decide +kernel
theorem c8_2_0_1 : cc 8 2 0 1=true := by decide +kernel
theorem v8_2_0_1 : vc 8 2 0 1=true ∧ ∀ j,tangent 8 2 0 j 1=true := by decide +kernel
theorem c8_2_0_2 : cc 8 2 0 2=true := by decide +kernel
theorem v8_2_0_2 : vc 8 2 0 2=true ∧ ∀ j,tangent 8 2 0 j 2=true := by decide +kernel
theorem c8_2_0_3 : cc 8 2 0 3=true := by decide +kernel
theorem v8_2_0_3 : vc 8 2 0 3=true ∧ ∀ j,tangent 8 2 0 j 3=true := by decide +kernel
theorem c8_2_0_4 : cc 8 2 0 4=true := by decide +kernel
theorem v8_2_0_4 : vc 8 2 0 4=true ∧ ∀ j,tangent 8 2 0 j 4=true := by decide +kernel
theorem c8_2_0_5 : cc 8 2 0 5=true := by decide +kernel
theorem v8_2_0_5 : vc 8 2 0 5=true ∧ ∀ j,tangent 8 2 0 j 5=true := by decide +kernel
end HopfSpec.Round2lArc
