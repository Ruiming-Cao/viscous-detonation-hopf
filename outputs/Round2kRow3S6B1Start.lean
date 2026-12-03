import Round2kFastData
namespace HopfSpec.Round2kArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem cs3_6_1 : ∀ m : Fin 17,square 3 6 1 0 m=sq (fc 3 6 1) m := by decide +kernel
theorem vs3_6_1 : ∀ m : Fin 13,vsq 3 6 1 0 m=sq (fv 3 6 1 0) m := by decide +kernel
private theorem e3_6_1_0 : ∀ m : Fin 13,vsq 3 6 1 1 m=dsq (fv 3 6 1 0) (fv 3 6 1 1) m := by decide +kernel
private theorem e3_6_1_1 : ∀ m : Fin 13,vsq 3 6 1 2 m=dsq (fv 3 6 1 0) (fv 3 6 1 2) m := by decide +kernel
private theorem e3_6_1_2 : ∀ m : Fin 13,vsq 3 6 1 3 m=dsq (fv 3 6 1 0) (fv 3 6 1 3) m := by decide +kernel
private theorem e3_6_1_3 : ∀ m : Fin 13,vsq 3 6 1 4 m=dsq (fv 3 6 1 0) (fv 3 6 1 4) m := by decide +kernel
theorem ds3_6_1 (j:Fin 4) : ∀ m : Fin 13,vsq 3 6 1 (j.val+1) m=dsq (fv 3 6 1 0) (fv 3 6 1 (j.val+1)) m := by
  fin_cases j
  · exact e3_6_1_0
  · exact e3_6_1_1
  · exact e3_6_1_2
  · exact e3_6_1_3
theorem ci3_6_1 : initialCheck physical (cTable 3 6 1) 16 64=true := by decide +kernel
theorem vi3_6_1 : initialCheck physical (table 3 6 1) 16 64=true := by decide +kernel
theorem di3_6_1 : ∀ j,dirInitialCheck (table 3 6 1) (dir 3 6 1 j)=true := by decide +kernel
theorem c3_6_1_0 : cc 3 6 1 0=true := by decide +kernel
theorem v3_6_1_0 : vc 3 6 1 0=true ∧ ∀ j,tangent 3 6 1 j 0=true := by decide +kernel
theorem c3_6_1_1 : cc 3 6 1 1=true := by decide +kernel
theorem v3_6_1_1 : vc 3 6 1 1=true ∧ ∀ j,tangent 3 6 1 j 1=true := by decide +kernel
theorem c3_6_1_2 : cc 3 6 1 2=true := by decide +kernel
theorem v3_6_1_2 : vc 3 6 1 2=true ∧ ∀ j,tangent 3 6 1 j 2=true := by decide +kernel
theorem c3_6_1_3 : cc 3 6 1 3=true := by decide +kernel
theorem v3_6_1_3 : vc 3 6 1 3=true ∧ ∀ j,tangent 3 6 1 j 3=true := by decide +kernel
theorem c3_6_1_4 : cc 3 6 1 4=true := by decide +kernel
theorem v3_6_1_4 : vc 3 6 1 4=true ∧ ∀ j,tangent 3 6 1 j 4=true := by decide +kernel
theorem c3_6_1_5 : cc 3 6 1 5=true := by decide +kernel
theorem v3_6_1_5 : vc 3 6 1 5=true ∧ ∀ j,tangent 3 6 1 j 5=true := by decide +kernel
end HopfSpec.Round2kArc
