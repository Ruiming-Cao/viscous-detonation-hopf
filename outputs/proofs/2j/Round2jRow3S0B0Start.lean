import Round2jFastData
namespace HopfSpec.Round2jArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem cs3_0_0 : ∀ m : Fin 15,square 3 0 0 0 m=sq (fc 3 0 0) m := by decide +kernel
theorem vs3_0_0 : ∀ m : Fin 13,vsq 3 0 0 0 m=sq (fv 3 0 0 0) m := by decide +kernel
private theorem e3_0_0_0 : ∀ m : Fin 13,vsq 3 0 0 1 m=dsq (fv 3 0 0 0) (fv 3 0 0 1) m := by decide +kernel
private theorem e3_0_0_1 : ∀ m : Fin 13,vsq 3 0 0 2 m=dsq (fv 3 0 0 0) (fv 3 0 0 2) m := by decide +kernel
private theorem e3_0_0_2 : ∀ m : Fin 13,vsq 3 0 0 3 m=dsq (fv 3 0 0 0) (fv 3 0 0 3) m := by decide +kernel
private theorem e3_0_0_3 : ∀ m : Fin 13,vsq 3 0 0 4 m=dsq (fv 3 0 0 0) (fv 3 0 0 4) m := by decide +kernel
theorem ds3_0_0 (j:Fin 4) : ∀ m : Fin 13,vsq 3 0 0 (j.val+1) m=dsq (fv 3 0 0 0) (fv 3 0 0 (j.val+1)) m := by
  fin_cases j
  · exact e3_0_0_0
  · exact e3_0_0_1
  · exact e3_0_0_2
  · exact e3_0_0_3
theorem ci3_0_0 : initialCheck physical (cTable 3 0 0) 16 64=true := by decide +kernel
theorem vi3_0_0 : initialCheck physical (table 3 0 0) 16 64=true := by decide +kernel
theorem di3_0_0 : ∀ j,dirInitialCheck (table 3 0 0) (dir 3 0 0 j)=true := by decide +kernel
theorem c3_0_0_0 : cc 3 0 0 0=true := by decide +kernel
theorem v3_0_0_0 : vc 3 0 0 0=true ∧ ∀ j,tangent 3 0 0 j 0=true := by decide +kernel
theorem c3_0_0_1 : cc 3 0 0 1=true := by decide +kernel
theorem v3_0_0_1 : vc 3 0 0 1=true ∧ ∀ j,tangent 3 0 0 j 1=true := by decide +kernel
theorem c3_0_0_2 : cc 3 0 0 2=true := by decide +kernel
theorem v3_0_0_2 : vc 3 0 0 2=true ∧ ∀ j,tangent 3 0 0 j 2=true := by decide +kernel
theorem c3_0_0_3 : cc 3 0 0 3=true := by decide +kernel
theorem v3_0_0_3 : vc 3 0 0 3=true ∧ ∀ j,tangent 3 0 0 j 3=true := by decide +kernel
theorem c3_0_0_4 : cc 3 0 0 4=true := by decide +kernel
theorem v3_0_0_4 : vc 3 0 0 4=true ∧ ∀ j,tangent 3 0 0 j 4=true := by decide +kernel
theorem c3_0_0_5 : cc 3 0 0 5=true := by decide +kernel
theorem v3_0_0_5 : vc 3 0 0 5=true ∧ ∀ j,tangent 3 0 0 j 5=true := by decide +kernel
end HopfSpec.Round2jArc
