import Round2oLeftGainCore
namespace HopfSpec.FrozenMatching
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem left_gain_group_10 : ∀ t : Fin 64, leftTicks (leftGroupRow 10 t) := by decide +kernel
end HopfSpec.FrozenMatching
