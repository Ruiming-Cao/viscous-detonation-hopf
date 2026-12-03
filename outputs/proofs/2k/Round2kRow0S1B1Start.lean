import Round2kFastData
namespace HopfSpec.Round2kArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem cs0_1_1 : ∀ m : Fin 17,square 0 1 1 0 m=sq (fc 0 1 1) m := by decide +kernel
theorem vs0_1_1 : ∀ m : Fin 13,vsq 0 1 1 0 m=sq (fv 0 1 1 0) m := by decide +kernel
private theorem e0_1_1_0 : ∀ m : Fin 13,vsq 0 1 1 1 m=dsq (fv 0 1 1 0) (fv 0 1 1 1) m := by decide +kernel
private theorem e0_1_1_1 : ∀ m : Fin 13,vsq 0 1 1 2 m=dsq (fv 0 1 1 0) (fv 0 1 1 2) m := by decide +kernel
private theorem e0_1_1_2 : ∀ m : Fin 13,vsq 0 1 1 3 m=dsq (fv 0 1 1 0) (fv 0 1 1 3) m := by decide +kernel
private theorem e0_1_1_3 : ∀ m : Fin 13,vsq 0 1 1 4 m=dsq (fv 0 1 1 0) (fv 0 1 1 4) m := by decide +kernel
theorem ds0_1_1 (j:Fin 4) : ∀ m : Fin 13,vsq 0 1 1 (j.val+1) m=dsq (fv 0 1 1 0) (fv 0 1 1 (j.val+1)) m := by
  fin_cases j
  · exact e0_1_1_0
  · exact e0_1_1_1
  · exact e0_1_1_2
  · exact e0_1_1_3
theorem ci0_1_1 : initialCheck physical (cTable 0 1 1) 16 64=true := by decide +kernel
theorem vi0_1_1 : initialCheck physical (table 0 1 1) 16 64=true := by decide +kernel
theorem di0_1_1 : ∀ j,dirInitialCheck (table 0 1 1) (dir 0 1 1 j)=true := by decide +kernel
theorem c0_1_1_0 : cc 0 1 1 0=true := by decide +kernel
theorem v0_1_1_0 : vc 0 1 1 0=true ∧ ∀ j,tangent 0 1 1 j 0=true := by decide +kernel
theorem c0_1_1_1 : cc 0 1 1 1=true := by decide +kernel
theorem v0_1_1_1 : vc 0 1 1 1=true ∧ ∀ j,tangent 0 1 1 j 1=true := by decide +kernel
theorem c0_1_1_2 : cc 0 1 1 2=true := by decide +kernel
theorem v0_1_1_2 : vc 0 1 1 2=true ∧ ∀ j,tangent 0 1 1 j 2=true := by decide +kernel
theorem c0_1_1_3 : cc 0 1 1 3=true := by decide +kernel
theorem v0_1_1_3 : vc 0 1 1 3=true ∧ ∀ j,tangent 0 1 1 j 3=true := by decide +kernel
theorem c0_1_1_4 : cc 0 1 1 4=true := by decide +kernel
theorem v0_1_1_4 : vc 0 1 1 4=true ∧ ∀ j,tangent 0 1 1 j 4=true := by decide +kernel
theorem c0_1_1_5 : cc 0 1 1 5=true := by decide +kernel
theorem v0_1_1_5 : vc 0 1 1 5=true ∧ ∀ j,tangent 0 1 1 j 5=true := by decide +kernel
end HopfSpec.Round2kArc
