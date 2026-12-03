import TailArc670Data
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem cs8_0 : ∀ m : Fin 15, csq 8 0 m=sq (fc 8 0) m := by decide +kernel
theorem ci8_0 : initialCheck physical (cTable 8 0) 16 64=true := by decide +kernel
theorem c8_0_0 : cc 8 0 0=true := by decide +kernel
theorem c8_0_1 : cc 8 0 1=true := by decide +kernel
theorem c8_0_2 : cc 8 0 2=true := by decide +kernel
theorem c8_0_3 : cc 8 0 3=true := by decide +kernel
theorem c8_0_4 : cc 8 0 4=true := by decide +kernel
theorem c8_0_5 : cc 8 0 5=true := by decide +kernel
end HopfSpec.TailArc670
