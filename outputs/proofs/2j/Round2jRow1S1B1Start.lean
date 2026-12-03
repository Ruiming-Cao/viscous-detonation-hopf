import Round2jFastData
namespace HopfSpec.Round2jArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem cs1_1_1 : ∀ m : Fin 15,square 1 1 1 0 m=sq (fc 1 1 1) m := by decide +kernel
theorem vs1_1_1 : ∀ m : Fin 13,vsq 1 1 1 0 m=sq (fv 1 1 1 0) m := by decide +kernel
private theorem e1_1_1_0 : ∀ m : Fin 13,vsq 1 1 1 1 m=dsq (fv 1 1 1 0) (fv 1 1 1 1) m := by decide +kernel
private theorem e1_1_1_1 : ∀ m : Fin 13,vsq 1 1 1 2 m=dsq (fv 1 1 1 0) (fv 1 1 1 2) m := by decide +kernel
private theorem e1_1_1_2 : ∀ m : Fin 13,vsq 1 1 1 3 m=dsq (fv 1 1 1 0) (fv 1 1 1 3) m := by decide +kernel
private theorem e1_1_1_3 : ∀ m : Fin 13,vsq 1 1 1 4 m=dsq (fv 1 1 1 0) (fv 1 1 1 4) m := by decide +kernel
theorem ds1_1_1 (j:Fin 4) : ∀ m : Fin 13,vsq 1 1 1 (j.val+1) m=dsq (fv 1 1 1 0) (fv 1 1 1 (j.val+1)) m := by
  fin_cases j
  · exact e1_1_1_0
  · exact e1_1_1_1
  · exact e1_1_1_2
  · exact e1_1_1_3
theorem ci1_1_1 : initialCheck physical (cTable 1 1 1) 16 64=true := by decide +kernel
theorem vi1_1_1 : initialCheck physical (table 1 1 1) 16 64=true := by decide +kernel
theorem di1_1_1 : ∀ j,dirInitialCheck (table 1 1 1) (dir 1 1 1 j)=true := by decide +kernel
theorem c1_1_1_0 : cc 1 1 1 0=true := by decide +kernel
theorem v1_1_1_0 : vc 1 1 1 0=true ∧ ∀ j,tangent 1 1 1 j 0=true := by decide +kernel
theorem c1_1_1_1 : cc 1 1 1 1=true := by decide +kernel
theorem v1_1_1_1 : vc 1 1 1 1=true ∧ ∀ j,tangent 1 1 1 j 1=true := by decide +kernel
theorem c1_1_1_2 : cc 1 1 1 2=true := by decide +kernel
theorem v1_1_1_2 : vc 1 1 1 2=true ∧ ∀ j,tangent 1 1 1 j 2=true := by decide +kernel
theorem c1_1_1_3 : cc 1 1 1 3=true := by decide +kernel
theorem v1_1_1_3 : vc 1 1 1 3=true ∧ ∀ j,tangent 1 1 1 j 3=true := by decide +kernel
theorem c1_1_1_4 : cc 1 1 1 4=true := by decide +kernel
theorem v1_1_1_4 : vc 1 1 1 4=true ∧ ∀ j,tangent 1 1 1 j 4=true := by decide +kernel
theorem c1_1_1_5 : cc 1 1 1 5=true := by decide +kernel
theorem v1_1_1_5 : vc 1 1 1 5=true ∧ ∀ j,tangent 1 1 1 j 5=true := by decide +kernel
end HopfSpec.Round2jArc
