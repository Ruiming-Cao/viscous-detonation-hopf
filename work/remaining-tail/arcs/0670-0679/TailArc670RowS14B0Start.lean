import TailArc670Data
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem cs14_0 : ∀ m : Fin 15, csq 14 0 m=sq (fc 14 0) m := by decide +kernel
theorem ci14_0 : initialCheck physical (cTable 14 0) 16 64=true := by decide +kernel
theorem c14_0_0 : cc 14 0 0=true := by decide +kernel
theorem c14_0_1 : cc 14 0 1=true := by decide +kernel
theorem c14_0_2 : cc 14 0 2=true := by decide +kernel
theorem c14_0_3 : cc 14 0 3=true := by decide +kernel
theorem c14_0_4 : cc 14 0 4=true := by decide +kernel
theorem c14_0_5 : cc 14 0 5=true := by decide +kernel
end HopfSpec.TailArc670
