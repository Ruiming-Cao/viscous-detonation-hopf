import Round2mFastData
namespace HopfSpec.Round2mArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem cs15_4_1 : ∀ m : Fin 17,square 15 4 1 0 m=sq (fc 15 4 1) m := by decide +kernel
theorem vs15_4_1 : ∀ m : Fin 13,vsq 15 4 1 0 m=sq (fv 15 4 1 0) m := by decide +kernel
private theorem e15_4_1_0 : ∀ m : Fin 13,vsq 15 4 1 1 m=dsq (fv 15 4 1 0) (fv 15 4 1 1) m := by decide +kernel
private theorem e15_4_1_1 : ∀ m : Fin 13,vsq 15 4 1 2 m=dsq (fv 15 4 1 0) (fv 15 4 1 2) m := by decide +kernel
private theorem e15_4_1_2 : ∀ m : Fin 13,vsq 15 4 1 3 m=dsq (fv 15 4 1 0) (fv 15 4 1 3) m := by decide +kernel
private theorem e15_4_1_3 : ∀ m : Fin 13,vsq 15 4 1 4 m=dsq (fv 15 4 1 0) (fv 15 4 1 4) m := by decide +kernel
theorem ds15_4_1 (j:Fin 4) : ∀ m : Fin 13,vsq 15 4 1 (j.val+1) m=dsq (fv 15 4 1 0) (fv 15 4 1 (j.val+1)) m := by
  fin_cases j
  · exact e15_4_1_0
  · exact e15_4_1_1
  · exact e15_4_1_2
  · exact e15_4_1_3
theorem ci15_4_1 : initialCheck physical (cTable 15 4 1) 16 64=true := by decide +kernel
theorem vi15_4_1 : initialCheck physical (table 15 4 1) 16 64=true := by decide +kernel
theorem di15_4_1 : ∀ j,dirInitialCheck (table 15 4 1) (dir 15 4 1 j)=true := by decide +kernel
theorem c15_4_1_0 : cc 15 4 1 0=true := by decide +kernel
theorem v15_4_1_0 : vc 15 4 1 0=true ∧ ∀ j,tangent 15 4 1 j 0=true := by decide +kernel
theorem c15_4_1_1 : cc 15 4 1 1=true := by decide +kernel
theorem v15_4_1_1 : vc 15 4 1 1=true ∧ ∀ j,tangent 15 4 1 j 1=true := by decide +kernel
theorem c15_4_1_2 : cc 15 4 1 2=true := by decide +kernel
theorem v15_4_1_2 : vc 15 4 1 2=true ∧ ∀ j,tangent 15 4 1 j 2=true := by decide +kernel
theorem c15_4_1_3 : cc 15 4 1 3=true := by decide +kernel
theorem v15_4_1_3 : vc 15 4 1 3=true ∧ ∀ j,tangent 15 4 1 j 3=true := by decide +kernel
theorem c15_4_1_4 : cc 15 4 1 4=true := by decide +kernel
theorem v15_4_1_4 : vc 15 4 1 4=true ∧ ∀ j,tangent 15 4 1 j 4=true := by decide +kernel
theorem c15_4_1_5 : cc 15 4 1 5=true := by decide +kernel
theorem v15_4_1_5 : vc 15 4 1 5=true ∧ ∀ j,tangent 15 4 1 j 5=true := by decide +kernel
end HopfSpec.Round2mArc
