import TailArc670Data
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem cs11_0 : ∀ m : Fin 15, csq 11 0 m=sq (fc 11 0) m := by decide +kernel
theorem ci11_0 : initialCheck physical (cTable 11 0) 16 64=true := by decide +kernel
theorem c11_0_0 : cc 11 0 0=true := by decide +kernel
theorem c11_0_1 : cc 11 0 1=true := by decide +kernel
theorem c11_0_2 : cc 11 0 2=true := by decide +kernel
theorem c11_0_3 : cc 11 0 3=true := by decide +kernel
theorem c11_0_4 : cc 11 0 4=true := by decide +kernel
theorem c11_0_5 : cc 11 0 5=true := by decide +kernel
end HopfSpec.TailArc670
