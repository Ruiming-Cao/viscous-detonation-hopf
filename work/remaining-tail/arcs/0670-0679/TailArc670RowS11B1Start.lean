import TailArc670Data
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem cs11_1 : ∀ m : Fin 15, csq 11 1 m=sq (fc 11 1) m := by decide +kernel
theorem ci11_1 : initialCheck physical (cTable 11 1) 16 64=true := by decide +kernel
theorem c11_1_0 : cc 11 1 0=true := by decide +kernel
theorem c11_1_1 : cc 11 1 1=true := by decide +kernel
theorem c11_1_2 : cc 11 1 2=true := by decide +kernel
theorem c11_1_3 : cc 11 1 3=true := by decide +kernel
theorem c11_1_4 : cc 11 1 4=true := by decide +kernel
theorem c11_1_5 : cc 11 1 5=true := by decide +kernel
end HopfSpec.TailArc670
