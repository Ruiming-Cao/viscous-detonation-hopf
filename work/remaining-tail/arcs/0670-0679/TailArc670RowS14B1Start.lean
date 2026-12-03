import TailArc670Data
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem cs14_1 : ∀ m : Fin 15, csq 14 1 m=sq (fc 14 1) m := by decide +kernel
theorem ci14_1 : initialCheck physical (cTable 14 1) 16 64=true := by decide +kernel
theorem c14_1_0 : cc 14 1 0=true := by decide +kernel
theorem c14_1_1 : cc 14 1 1=true := by decide +kernel
theorem c14_1_2 : cc 14 1 2=true := by decide +kernel
theorem c14_1_3 : cc 14 1 3=true := by decide +kernel
theorem c14_1_4 : cc 14 1 4=true := by decide +kernel
theorem c14_1_5 : cc 14 1 5=true := by decide +kernel
end HopfSpec.TailArc670
