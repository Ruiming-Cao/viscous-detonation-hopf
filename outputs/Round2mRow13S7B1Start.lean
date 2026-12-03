import Round2mFastData
namespace HopfSpec.Round2mArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem cs13_7_1 : ∀ m : Fin 17,square 13 7 1 0 m=sq (fc 13 7 1) m := by decide +kernel
theorem vs13_7_1 : ∀ m : Fin 13,vsq 13 7 1 0 m=sq (fv 13 7 1 0) m := by decide +kernel
private theorem e13_7_1_0 : ∀ m : Fin 13,vsq 13 7 1 1 m=dsq (fv 13 7 1 0) (fv 13 7 1 1) m := by decide +kernel
private theorem e13_7_1_1 : ∀ m : Fin 13,vsq 13 7 1 2 m=dsq (fv 13 7 1 0) (fv 13 7 1 2) m := by decide +kernel
private theorem e13_7_1_2 : ∀ m : Fin 13,vsq 13 7 1 3 m=dsq (fv 13 7 1 0) (fv 13 7 1 3) m := by decide +kernel
private theorem e13_7_1_3 : ∀ m : Fin 13,vsq 13 7 1 4 m=dsq (fv 13 7 1 0) (fv 13 7 1 4) m := by decide +kernel
theorem ds13_7_1 (j:Fin 4) : ∀ m : Fin 13,vsq 13 7 1 (j.val+1) m=dsq (fv 13 7 1 0) (fv 13 7 1 (j.val+1)) m := by
  fin_cases j
  · exact e13_7_1_0
  · exact e13_7_1_1
  · exact e13_7_1_2
  · exact e13_7_1_3
theorem ci13_7_1 : initialCheck physical (cTable 13 7 1) 16 64=true := by decide +kernel
theorem vi13_7_1 : initialCheck physical (table 13 7 1) 16 64=true := by decide +kernel
theorem di13_7_1 : ∀ j,dirInitialCheck (table 13 7 1) (dir 13 7 1 j)=true := by decide +kernel
theorem c13_7_1_0 : cc 13 7 1 0=true := by decide +kernel
theorem v13_7_1_0 : vc 13 7 1 0=true ∧ ∀ j,tangent 13 7 1 j 0=true := by decide +kernel
theorem c13_7_1_1 : cc 13 7 1 1=true := by decide +kernel
theorem v13_7_1_1 : vc 13 7 1 1=true ∧ ∀ j,tangent 13 7 1 j 1=true := by decide +kernel
theorem c13_7_1_2 : cc 13 7 1 2=true := by decide +kernel
theorem v13_7_1_2 : vc 13 7 1 2=true ∧ ∀ j,tangent 13 7 1 j 2=true := by decide +kernel
theorem c13_7_1_3 : cc 13 7 1 3=true := by decide +kernel
theorem v13_7_1_3 : vc 13 7 1 3=true ∧ ∀ j,tangent 13 7 1 j 3=true := by decide +kernel
theorem c13_7_1_4 : cc 13 7 1 4=true := by decide +kernel
theorem v13_7_1_4 : vc 13 7 1 4=true ∧ ∀ j,tangent 13 7 1 j 4=true := by decide +kernel
theorem c13_7_1_5 : cc 13 7 1 5=true := by decide +kernel
theorem v13_7_1_5 : vc 13 7 1 5=true ∧ ∀ j,tangent 13 7 1 j 5=true := by decide +kernel
end HopfSpec.Round2mArc
