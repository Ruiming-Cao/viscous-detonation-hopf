import TailArc670Data
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem cs10_1 : ∀ m : Fin 15, csq 10 1 m=sq (fc 10 1) m := by decide +kernel
theorem ci10_1 : initialCheck physical (cTable 10 1) 16 64=true := by decide +kernel
theorem c10_1_0 : cc 10 1 0=true := by decide +kernel
theorem c10_1_1 : cc 10 1 1=true := by decide +kernel
theorem c10_1_2 : cc 10 1 2=true := by decide +kernel
theorem c10_1_3 : cc 10 1 3=true := by decide +kernel
theorem c10_1_4 : cc 10 1 4=true := by decide +kernel
theorem c10_1_5 : cc 10 1 5=true := by decide +kernel
end HopfSpec.TailArc670
