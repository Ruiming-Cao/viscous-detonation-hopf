import Round2mFastData
namespace HopfSpec.Round2mArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem cs14_6_1 : ∀ m : Fin 17,square 14 6 1 0 m=sq (fc 14 6 1) m := by decide +kernel
theorem vs14_6_1 : ∀ m : Fin 13,vsq 14 6 1 0 m=sq (fv 14 6 1 0) m := by decide +kernel
private theorem e14_6_1_0 : ∀ m : Fin 13,vsq 14 6 1 1 m=dsq (fv 14 6 1 0) (fv 14 6 1 1) m := by decide +kernel
private theorem e14_6_1_1 : ∀ m : Fin 13,vsq 14 6 1 2 m=dsq (fv 14 6 1 0) (fv 14 6 1 2) m := by decide +kernel
private theorem e14_6_1_2 : ∀ m : Fin 13,vsq 14 6 1 3 m=dsq (fv 14 6 1 0) (fv 14 6 1 3) m := by decide +kernel
private theorem e14_6_1_3 : ∀ m : Fin 13,vsq 14 6 1 4 m=dsq (fv 14 6 1 0) (fv 14 6 1 4) m := by decide +kernel
theorem ds14_6_1 (j:Fin 4) : ∀ m : Fin 13,vsq 14 6 1 (j.val+1) m=dsq (fv 14 6 1 0) (fv 14 6 1 (j.val+1)) m := by
  fin_cases j
  · exact e14_6_1_0
  · exact e14_6_1_1
  · exact e14_6_1_2
  · exact e14_6_1_3
theorem ci14_6_1 : initialCheck physical (cTable 14 6 1) 16 64=true := by decide +kernel
theorem vi14_6_1 : initialCheck physical (table 14 6 1) 16 64=true := by decide +kernel
theorem di14_6_1 : ∀ j,dirInitialCheck (table 14 6 1) (dir 14 6 1 j)=true := by decide +kernel
theorem c14_6_1_0 : cc 14 6 1 0=true := by decide +kernel
theorem v14_6_1_0 : vc 14 6 1 0=true ∧ ∀ j,tangent 14 6 1 j 0=true := by decide +kernel
theorem c14_6_1_1 : cc 14 6 1 1=true := by decide +kernel
theorem v14_6_1_1 : vc 14 6 1 1=true ∧ ∀ j,tangent 14 6 1 j 1=true := by decide +kernel
theorem c14_6_1_2 : cc 14 6 1 2=true := by decide +kernel
theorem v14_6_1_2 : vc 14 6 1 2=true ∧ ∀ j,tangent 14 6 1 j 2=true := by decide +kernel
theorem c14_6_1_3 : cc 14 6 1 3=true := by decide +kernel
theorem v14_6_1_3 : vc 14 6 1 3=true ∧ ∀ j,tangent 14 6 1 j 3=true := by decide +kernel
theorem c14_6_1_4 : cc 14 6 1 4=true := by decide +kernel
theorem v14_6_1_4 : vc 14 6 1 4=true ∧ ∀ j,tangent 14 6 1 j 4=true := by decide +kernel
theorem c14_6_1_5 : cc 14 6 1 5=true := by decide +kernel
theorem v14_6_1_5 : vc 14 6 1 5=true ∧ ∀ j,tangent 14 6 1 j 5=true := by decide +kernel
end HopfSpec.Round2mArc
