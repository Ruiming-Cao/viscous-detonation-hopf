import Round2oLeftGainCore
namespace HopfSpec.FrozenMatching
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem left_gain_group_08 : ∀ t : Fin 64, leftTicks (leftGroupRow 8 t) := by decide +kernel
end HopfSpec.FrozenMatching
