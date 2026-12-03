import Round2kFastData
namespace HopfSpec.Round2kArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem cs5_0_1 : ∀ m : Fin 17,square 5 0 1 0 m=sq (fc 5 0 1) m := by decide +kernel
theorem vs5_0_1 : ∀ m : Fin 13,vsq 5 0 1 0 m=sq (fv 5 0 1 0) m := by decide +kernel
private theorem e5_0_1_0 : ∀ m : Fin 13,vsq 5 0 1 1 m=dsq (fv 5 0 1 0) (fv 5 0 1 1) m := by decide +kernel
private theorem e5_0_1_1 : ∀ m : Fin 13,vsq 5 0 1 2 m=dsq (fv 5 0 1 0) (fv 5 0 1 2) m := by decide +kernel
private theorem e5_0_1_2 : ∀ m : Fin 13,vsq 5 0 1 3 m=dsq (fv 5 0 1 0) (fv 5 0 1 3) m := by decide +kernel
private theorem e5_0_1_3 : ∀ m : Fin 13,vsq 5 0 1 4 m=dsq (fv 5 0 1 0) (fv 5 0 1 4) m := by decide +kernel
theorem ds5_0_1 (j:Fin 4) : ∀ m : Fin 13,vsq 5 0 1 (j.val+1) m=dsq (fv 5 0 1 0) (fv 5 0 1 (j.val+1)) m := by
  fin_cases j
  · exact e5_0_1_0
  · exact e5_0_1_1
  · exact e5_0_1_2
  · exact e5_0_1_3
theorem ci5_0_1 : initialCheck physical (cTable 5 0 1) 16 64=true := by decide +kernel
theorem vi5_0_1 : initialCheck physical (table 5 0 1) 16 64=true := by decide +kernel
theorem di5_0_1 : ∀ j,dirInitialCheck (table 5 0 1) (dir 5 0 1 j)=true := by decide +kernel
theorem c5_0_1_0 : cc 5 0 1 0=true := by decide +kernel
theorem v5_0_1_0 : vc 5 0 1 0=true ∧ ∀ j,tangent 5 0 1 j 0=true := by decide +kernel
theorem c5_0_1_1 : cc 5 0 1 1=true := by decide +kernel
theorem v5_0_1_1 : vc 5 0 1 1=true ∧ ∀ j,tangent 5 0 1 j 1=true := by decide +kernel
theorem c5_0_1_2 : cc 5 0 1 2=true := by decide +kernel
theorem v5_0_1_2 : vc 5 0 1 2=true ∧ ∀ j,tangent 5 0 1 j 2=true := by decide +kernel
theorem c5_0_1_3 : cc 5 0 1 3=true := by decide +kernel
theorem v5_0_1_3 : vc 5 0 1 3=true ∧ ∀ j,tangent 5 0 1 j 3=true := by decide +kernel
theorem c5_0_1_4 : cc 5 0 1 4=true := by decide +kernel
theorem v5_0_1_4 : vc 5 0 1 4=true ∧ ∀ j,tangent 5 0 1 j 4=true := by decide +kernel
theorem c5_0_1_5 : cc 5 0 1 5=true := by decide +kernel
theorem v5_0_1_5 : vc 5 0 1 5=true ∧ ∀ j,tangent 5 0 1 j 5=true := by decide +kernel
end HopfSpec.Round2kArc
