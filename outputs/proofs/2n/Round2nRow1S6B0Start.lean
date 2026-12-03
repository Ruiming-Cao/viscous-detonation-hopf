import Round2nFastData
namespace HopfSpec.Round2nArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem cs1_6_0 : ∀ m : Fin 15,square 1 6 0 0 m=sq (fc 1 6 0) m := by decide +kernel
theorem vs1_6_0 : ∀ m : Fin 11,vsq 1 6 0 0 m=sq (fv 1 6 0 0) m := by decide +kernel
private theorem e1_6_0_0 : ∀ m : Fin 11,vsq 1 6 0 1 m=dsq (fv 1 6 0 0) (fv 1 6 0 1) m := by decide +kernel
private theorem e1_6_0_1 : ∀ m : Fin 11,vsq 1 6 0 2 m=dsq (fv 1 6 0 0) (fv 1 6 0 2) m := by decide +kernel
private theorem e1_6_0_2 : ∀ m : Fin 11,vsq 1 6 0 3 m=dsq (fv 1 6 0 0) (fv 1 6 0 3) m := by decide +kernel
private theorem e1_6_0_3 : ∀ m : Fin 11,vsq 1 6 0 4 m=dsq (fv 1 6 0 0) (fv 1 6 0 4) m := by decide +kernel
theorem ds1_6_0 (j:Fin 4) : ∀ m : Fin 11,vsq 1 6 0 (j.val+1) m=dsq (fv 1 6 0 0) (fv 1 6 0 (j.val+1)) m := by
  fin_cases j
  · exact e1_6_0_0
  · exact e1_6_0_1
  · exact e1_6_0_2
  · exact e1_6_0_3
theorem ci1_6_0 : initialCheck physical (cTable 1 6 0) 16 64=true := by decide +kernel
theorem vi1_6_0 : initialCheck physical (table 1 6 0) 16 64=true := by decide +kernel
theorem di1_6_0 : ∀ j,dirInitialCheck (table 1 6 0) (dir 1 6 0 j)=true := by decide +kernel
theorem c1_6_0_0 : cc 1 6 0 0=true := by decide +kernel
theorem v1_6_0_0 : vc 1 6 0 0=true ∧ ∀ j,tangent 1 6 0 j 0=true := by decide +kernel
theorem c1_6_0_1 : cc 1 6 0 1=true := by decide +kernel
theorem v1_6_0_1 : vc 1 6 0 1=true ∧ ∀ j,tangent 1 6 0 j 1=true := by decide +kernel
theorem c1_6_0_2 : cc 1 6 0 2=true := by decide +kernel
theorem v1_6_0_2 : vc 1 6 0 2=true ∧ ∀ j,tangent 1 6 0 j 2=true := by decide +kernel
theorem c1_6_0_3 : cc 1 6 0 3=true := by decide +kernel
theorem v1_6_0_3 : vc 1 6 0 3=true ∧ ∀ j,tangent 1 6 0 j 3=true := by decide +kernel
theorem c1_6_0_4 : cc 1 6 0 4=true := by decide +kernel
theorem v1_6_0_4 : vc 1 6 0 4=true ∧ ∀ j,tangent 1 6 0 j 4=true := by decide +kernel
theorem c1_6_0_5 : cc 1 6 0 5=true := by decide +kernel
theorem v1_6_0_5 : vc 1 6 0 5=true ∧ ∀ j,tangent 1 6 0 j 5=true := by decide +kernel
end HopfSpec.Round2nArc
