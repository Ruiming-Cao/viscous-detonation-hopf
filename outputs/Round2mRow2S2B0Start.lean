import Round2mFastData
namespace HopfSpec.Round2mArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem cs2_2_0 : ∀ m : Fin 17,square 2 2 0 0 m=sq (fc 2 2 0) m := by decide +kernel
theorem vs2_2_0 : ∀ m : Fin 13,vsq 2 2 0 0 m=sq (fv 2 2 0 0) m := by decide +kernel
private theorem e2_2_0_0 : ∀ m : Fin 13,vsq 2 2 0 1 m=dsq (fv 2 2 0 0) (fv 2 2 0 1) m := by decide +kernel
private theorem e2_2_0_1 : ∀ m : Fin 13,vsq 2 2 0 2 m=dsq (fv 2 2 0 0) (fv 2 2 0 2) m := by decide +kernel
private theorem e2_2_0_2 : ∀ m : Fin 13,vsq 2 2 0 3 m=dsq (fv 2 2 0 0) (fv 2 2 0 3) m := by decide +kernel
private theorem e2_2_0_3 : ∀ m : Fin 13,vsq 2 2 0 4 m=dsq (fv 2 2 0 0) (fv 2 2 0 4) m := by decide +kernel
theorem ds2_2_0 (j:Fin 4) : ∀ m : Fin 13,vsq 2 2 0 (j.val+1) m=dsq (fv 2 2 0 0) (fv 2 2 0 (j.val+1)) m := by
  fin_cases j
  · exact e2_2_0_0
  · exact e2_2_0_1
  · exact e2_2_0_2
  · exact e2_2_0_3
theorem ci2_2_0 : initialCheck physical (cTable 2 2 0) 16 64=true := by decide +kernel
theorem vi2_2_0 : initialCheck physical (table 2 2 0) 16 64=true := by decide +kernel
theorem di2_2_0 : ∀ j,dirInitialCheck (table 2 2 0) (dir 2 2 0 j)=true := by decide +kernel
theorem c2_2_0_0 : cc 2 2 0 0=true := by decide +kernel
theorem v2_2_0_0 : vc 2 2 0 0=true ∧ ∀ j,tangent 2 2 0 j 0=true := by decide +kernel
theorem c2_2_0_1 : cc 2 2 0 1=true := by decide +kernel
theorem v2_2_0_1 : vc 2 2 0 1=true ∧ ∀ j,tangent 2 2 0 j 1=true := by decide +kernel
theorem c2_2_0_2 : cc 2 2 0 2=true := by decide +kernel
theorem v2_2_0_2 : vc 2 2 0 2=true ∧ ∀ j,tangent 2 2 0 j 2=true := by decide +kernel
theorem c2_2_0_3 : cc 2 2 0 3=true := by decide +kernel
theorem v2_2_0_3 : vc 2 2 0 3=true ∧ ∀ j,tangent 2 2 0 j 3=true := by decide +kernel
theorem c2_2_0_4 : cc 2 2 0 4=true := by decide +kernel
theorem v2_2_0_4 : vc 2 2 0 4=true ∧ ∀ j,tangent 2 2 0 j 4=true := by decide +kernel
theorem c2_2_0_5 : cc 2 2 0 5=true := by decide +kernel
theorem v2_2_0_5 : vc 2 2 0 5=true ∧ ∀ j,tangent 2 2 0 j 5=true := by decide +kernel
end HopfSpec.Round2mArc
