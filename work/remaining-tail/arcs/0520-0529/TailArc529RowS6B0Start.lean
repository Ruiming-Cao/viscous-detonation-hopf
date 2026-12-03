import TailArc529Data
namespace HopfSpec.TailArc529
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem cs6_0 : ∀ m : Fin 15, csq 6 0 m=sq (fc 6 0) m := by decide +kernel
theorem ci6_0 : initialCheck physical (cTable 6 0) 16 64=true := by decide +kernel
theorem c6_0_0 : cc 6 0 0=true := by decide +kernel
theorem c6_0_1 : cc 6 0 1=true := by decide +kernel
theorem c6_0_2 : cc 6 0 2=true := by decide +kernel
theorem c6_0_3 : cc 6 0 3=true := by decide +kernel
theorem c6_0_4 : cc 6 0 4=true := by decide +kernel
theorem c6_0_5 : cc 6 0 5=true := by decide +kernel
theorem vs6_0 : ∀ m : Fin 11, vsq 6 0 0 m=sq (fv 6 0 0) m := by decide +kernel
theorem vi6_0 : initialCheck physical (table 6 0) 16 64=true := by decide +kernel
theorem di6_0 : ∀ j,dirInitialCheck (table 6 0) (dir 6 0 j)=true := by decide +kernel
private theorem e6_0_0 : ∀ m : Fin 11,vsq 6 0 1 m=dsq (fv 6 0 0) (fv 6 0 1) m := by decide +kernel
private theorem e6_0_1 : ∀ m : Fin 11,vsq 6 0 2 m=dsq (fv 6 0 0) (fv 6 0 2) m := by decide +kernel
private theorem e6_0_2 : ∀ m : Fin 11,vsq 6 0 3 m=dsq (fv 6 0 0) (fv 6 0 3) m := by decide +kernel
private theorem e6_0_3 : ∀ m : Fin 11,vsq 6 0 4 m=dsq (fv 6 0 0) (fv 6 0 4) m := by decide +kernel
theorem ds6_0 (j : Fin 4) : ∀ m : Fin 11, vsq 6 0 (j.val+1) m=dsq (fv 6 0 0) (fv 6 0 (j.val+1)) m := by
  fin_cases j
  · exact e6_0_0
  · exact e6_0_1
  · exact e6_0_2
  · exact e6_0_3
theorem v6_0_0 : vc 6 0 0=true ∧ ∀ j,tangent 6 0 j 0=true := by decide +kernel
theorem v6_0_1 : vc 6 0 1=true ∧ ∀ j,tangent 6 0 j 1=true := by decide +kernel
theorem v6_0_2 : vc 6 0 2=true ∧ ∀ j,tangent 6 0 j 2=true := by decide +kernel
theorem v6_0_3 : vc 6 0 3=true ∧ ∀ j,tangent 6 0 j 3=true := by decide +kernel
theorem v6_0_4 : vc 6 0 4=true ∧ ∀ j,tangent 6 0 j 4=true := by decide +kernel
theorem v6_0_5 : vc 6 0 5=true ∧ ∀ j,tangent 6 0 j 5=true := by decide +kernel
end HopfSpec.TailArc529
