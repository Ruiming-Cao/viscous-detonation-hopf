import Round2iRow05B0Cache
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem order5_0_0 : cachedBase 5 0 0 = true ∧ ∀ j, cachedDir 5 0 j 0=true := by decide +kernel
theorem order5_0_1 : cachedBase 5 0 1 = true ∧ ∀ j, cachedDir 5 0 j 1=true := by decide +kernel
theorem order5_0_2 : cachedBase 5 0 2 = true ∧ ∀ j, cachedDir 5 0 j 2=true := by decide +kernel
theorem order5_0_3 : cachedBase 5 0 3 = true ∧ ∀ j, cachedDir 5 0 j 3=true := by decide +kernel
theorem order5_0_4 : cachedBase 5 0 4 = true ∧ ∀ j, cachedDir 5 0 j 4=true := by decide +kernel
theorem order5_0_5 : cachedBase 5 0 5 = true ∧ ∀ j, cachedDir 5 0 j 5=true := by decide +kernel
theorem order5_0_6 : cachedBase 5 0 6 = true ∧ ∀ j, cachedDir 5 0 j 6=true := by decide +kernel
theorem order5_0_7 : cachedBase 5 0 7 = true ∧ ∀ j, cachedDir 5 0 j 7=true := by decide +kernel
theorem order5_0_8 : cachedBase 5 0 8 = true ∧ ∀ j, cachedDir 5 0 j 8=true := by decide +kernel
end HopfSpec.Round2iArc
