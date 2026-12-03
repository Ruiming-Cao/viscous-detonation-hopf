import TailArc670Data
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem cs13_0 : ∀ m : Fin 15, csq 13 0 m=sq (fc 13 0) m := by decide +kernel
theorem ci13_0 : initialCheck physical (cTable 13 0) 16 64=true := by decide +kernel
theorem c13_0_0 : cc 13 0 0=true := by decide +kernel
theorem c13_0_1 : cc 13 0 1=true := by decide +kernel
theorem c13_0_2 : cc 13 0 2=true := by decide +kernel
theorem c13_0_3 : cc 13 0 3=true := by decide +kernel
theorem c13_0_4 : cc 13 0 4=true := by decide +kernel
theorem c13_0_5 : cc 13 0 5=true := by decide +kernel
end HopfSpec.TailArc670
