import Round2mFastData
namespace HopfSpec.Round2mArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem cs16_7_0 : ∀ m : Fin 17,square 16 7 0 0 m=sq (fc 16 7 0) m := by decide +kernel
theorem vs16_7_0 : ∀ m : Fin 13,vsq 16 7 0 0 m=sq (fv 16 7 0 0) m := by decide +kernel
private theorem e16_7_0_0 : ∀ m : Fin 13,vsq 16 7 0 1 m=dsq (fv 16 7 0 0) (fv 16 7 0 1) m := by decide +kernel
private theorem e16_7_0_1 : ∀ m : Fin 13,vsq 16 7 0 2 m=dsq (fv 16 7 0 0) (fv 16 7 0 2) m := by decide +kernel
private theorem e16_7_0_2 : ∀ m : Fin 13,vsq 16 7 0 3 m=dsq (fv 16 7 0 0) (fv 16 7 0 3) m := by decide +kernel
private theorem e16_7_0_3 : ∀ m : Fin 13,vsq 16 7 0 4 m=dsq (fv 16 7 0 0) (fv 16 7 0 4) m := by decide +kernel
theorem ds16_7_0 (j:Fin 4) : ∀ m : Fin 13,vsq 16 7 0 (j.val+1) m=dsq (fv 16 7 0 0) (fv 16 7 0 (j.val+1)) m := by
  fin_cases j
  · exact e16_7_0_0
  · exact e16_7_0_1
  · exact e16_7_0_2
  · exact e16_7_0_3
theorem ci16_7_0 : initialCheck physical (cTable 16 7 0) 16 64=true := by decide +kernel
theorem vi16_7_0 : initialCheck physical (table 16 7 0) 16 64=true := by decide +kernel
theorem di16_7_0 : ∀ j,dirInitialCheck (table 16 7 0) (dir 16 7 0 j)=true := by decide +kernel
theorem c16_7_0_0 : cc 16 7 0 0=true := by decide +kernel
theorem v16_7_0_0 : vc 16 7 0 0=true ∧ ∀ j,tangent 16 7 0 j 0=true := by decide +kernel
theorem c16_7_0_1 : cc 16 7 0 1=true := by decide +kernel
theorem v16_7_0_1 : vc 16 7 0 1=true ∧ ∀ j,tangent 16 7 0 j 1=true := by decide +kernel
theorem c16_7_0_2 : cc 16 7 0 2=true := by decide +kernel
theorem v16_7_0_2 : vc 16 7 0 2=true ∧ ∀ j,tangent 16 7 0 j 2=true := by decide +kernel
theorem c16_7_0_3 : cc 16 7 0 3=true := by decide +kernel
theorem v16_7_0_3 : vc 16 7 0 3=true ∧ ∀ j,tangent 16 7 0 j 3=true := by decide +kernel
theorem c16_7_0_4 : cc 16 7 0 4=true := by decide +kernel
theorem v16_7_0_4 : vc 16 7 0 4=true ∧ ∀ j,tangent 16 7 0 j 4=true := by decide +kernel
theorem c16_7_0_5 : cc 16 7 0 5=true := by decide +kernel
theorem v16_7_0_5 : vc 16 7 0 5=true ∧ ∀ j,tangent 16 7 0 j 5=true := by decide +kernel
end HopfSpec.Round2mArc
