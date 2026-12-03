import Round2lFastData
namespace HopfSpec.Round2lArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem cs7_5_0 : ∀ m : Fin 17,square 7 5 0 0 m=sq (fc 7 5 0) m := by decide +kernel
theorem vs7_5_0 : ∀ m : Fin 13,vsq 7 5 0 0 m=sq (fv 7 5 0 0) m := by decide +kernel
private theorem e7_5_0_0 : ∀ m : Fin 13,vsq 7 5 0 1 m=dsq (fv 7 5 0 0) (fv 7 5 0 1) m := by decide +kernel
private theorem e7_5_0_1 : ∀ m : Fin 13,vsq 7 5 0 2 m=dsq (fv 7 5 0 0) (fv 7 5 0 2) m := by decide +kernel
private theorem e7_5_0_2 : ∀ m : Fin 13,vsq 7 5 0 3 m=dsq (fv 7 5 0 0) (fv 7 5 0 3) m := by decide +kernel
private theorem e7_5_0_3 : ∀ m : Fin 13,vsq 7 5 0 4 m=dsq (fv 7 5 0 0) (fv 7 5 0 4) m := by decide +kernel
theorem ds7_5_0 (j:Fin 4) : ∀ m : Fin 13,vsq 7 5 0 (j.val+1) m=dsq (fv 7 5 0 0) (fv 7 5 0 (j.val+1)) m := by
  fin_cases j
  · exact e7_5_0_0
  · exact e7_5_0_1
  · exact e7_5_0_2
  · exact e7_5_0_3
theorem ci7_5_0 : initialCheck physical (cTable 7 5 0) 16 64=true := by decide +kernel
theorem vi7_5_0 : initialCheck physical (table 7 5 0) 16 64=true := by decide +kernel
theorem di7_5_0 : ∀ j,dirInitialCheck (table 7 5 0) (dir 7 5 0 j)=true := by decide +kernel
theorem c7_5_0_0 : cc 7 5 0 0=true := by decide +kernel
theorem v7_5_0_0 : vc 7 5 0 0=true ∧ ∀ j,tangent 7 5 0 j 0=true := by decide +kernel
theorem c7_5_0_1 : cc 7 5 0 1=true := by decide +kernel
theorem v7_5_0_1 : vc 7 5 0 1=true ∧ ∀ j,tangent 7 5 0 j 1=true := by decide +kernel
theorem c7_5_0_2 : cc 7 5 0 2=true := by decide +kernel
theorem v7_5_0_2 : vc 7 5 0 2=true ∧ ∀ j,tangent 7 5 0 j 2=true := by decide +kernel
theorem c7_5_0_3 : cc 7 5 0 3=true := by decide +kernel
theorem v7_5_0_3 : vc 7 5 0 3=true ∧ ∀ j,tangent 7 5 0 j 3=true := by decide +kernel
theorem c7_5_0_4 : cc 7 5 0 4=true := by decide +kernel
theorem v7_5_0_4 : vc 7 5 0 4=true ∧ ∀ j,tangent 7 5 0 j 4=true := by decide +kernel
theorem c7_5_0_5 : cc 7 5 0 5=true := by decide +kernel
theorem v7_5_0_5 : vc 7 5 0 5=true ∧ ∀ j,tangent 7 5 0 j 5=true := by decide +kernel
end HopfSpec.Round2lArc
