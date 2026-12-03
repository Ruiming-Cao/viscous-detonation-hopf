import Round2mFastData
namespace HopfSpec.Round2mArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem cs17_6_1 : ∀ m : Fin 17,square 17 6 1 0 m=sq (fc 17 6 1) m := by decide +kernel
theorem vs17_6_1 : ∀ m : Fin 13,vsq 17 6 1 0 m=sq (fv 17 6 1 0) m := by decide +kernel
private theorem e17_6_1_0 : ∀ m : Fin 13,vsq 17 6 1 1 m=dsq (fv 17 6 1 0) (fv 17 6 1 1) m := by decide +kernel
private theorem e17_6_1_1 : ∀ m : Fin 13,vsq 17 6 1 2 m=dsq (fv 17 6 1 0) (fv 17 6 1 2) m := by decide +kernel
private theorem e17_6_1_2 : ∀ m : Fin 13,vsq 17 6 1 3 m=dsq (fv 17 6 1 0) (fv 17 6 1 3) m := by decide +kernel
private theorem e17_6_1_3 : ∀ m : Fin 13,vsq 17 6 1 4 m=dsq (fv 17 6 1 0) (fv 17 6 1 4) m := by decide +kernel
theorem ds17_6_1 (j:Fin 4) : ∀ m : Fin 13,vsq 17 6 1 (j.val+1) m=dsq (fv 17 6 1 0) (fv 17 6 1 (j.val+1)) m := by
  fin_cases j
  · exact e17_6_1_0
  · exact e17_6_1_1
  · exact e17_6_1_2
  · exact e17_6_1_3
theorem ci17_6_1 : initialCheck physical (cTable 17 6 1) 16 64=true := by decide +kernel
theorem vi17_6_1 : initialCheck physical (table 17 6 1) 16 64=true := by decide +kernel
theorem di17_6_1 : ∀ j,dirInitialCheck (table 17 6 1) (dir 17 6 1 j)=true := by decide +kernel
theorem c17_6_1_0 : cc 17 6 1 0=true := by decide +kernel
theorem v17_6_1_0 : vc 17 6 1 0=true ∧ ∀ j,tangent 17 6 1 j 0=true := by decide +kernel
theorem c17_6_1_1 : cc 17 6 1 1=true := by decide +kernel
theorem v17_6_1_1 : vc 17 6 1 1=true ∧ ∀ j,tangent 17 6 1 j 1=true := by decide +kernel
theorem c17_6_1_2 : cc 17 6 1 2=true := by decide +kernel
theorem v17_6_1_2 : vc 17 6 1 2=true ∧ ∀ j,tangent 17 6 1 j 2=true := by decide +kernel
theorem c17_6_1_3 : cc 17 6 1 3=true := by decide +kernel
theorem v17_6_1_3 : vc 17 6 1 3=true ∧ ∀ j,tangent 17 6 1 j 3=true := by decide +kernel
theorem c17_6_1_4 : cc 17 6 1 4=true := by decide +kernel
theorem v17_6_1_4 : vc 17 6 1 4=true ∧ ∀ j,tangent 17 6 1 j 4=true := by decide +kernel
theorem c17_6_1_5 : cc 17 6 1 5=true := by decide +kernel
theorem v17_6_1_5 : vc 17 6 1 5=true ∧ ∀ j,tangent 17 6 1 j 5=true := by decide +kernel
end HopfSpec.Round2mArc
