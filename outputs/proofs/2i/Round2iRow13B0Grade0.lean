import Round2iRow13B0Cache
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem order13_0_0 : cachedBase 13 0 0 = true ∧ ∀ j, cachedDir 13 0 j 0=true := by decide +kernel
theorem order13_0_1 : cachedBase 13 0 1 = true ∧ ∀ j, cachedDir 13 0 j 1=true := by decide +kernel
theorem order13_0_2 : cachedBase 13 0 2 = true ∧ ∀ j, cachedDir 13 0 j 2=true := by decide +kernel
theorem order13_0_3 : cachedBase 13 0 3 = true ∧ ∀ j, cachedDir 13 0 j 3=true := by decide +kernel
theorem order13_0_4 : cachedBase 13 0 4 = true ∧ ∀ j, cachedDir 13 0 j 4=true := by decide +kernel
theorem order13_0_5 : cachedBase 13 0 5 = true ∧ ∀ j, cachedDir 13 0 j 5=true := by decide +kernel
theorem order13_0_6 : cachedBase 13 0 6 = true ∧ ∀ j, cachedDir 13 0 j 6=true := by decide +kernel
theorem order13_0_7 : cachedBase 13 0 7 = true ∧ ∀ j, cachedDir 13 0 j 7=true := by decide +kernel
theorem order13_0_8 : cachedBase 13 0 8 = true ∧ ∀ j, cachedDir 13 0 j 8=true := by decide +kernel
end HopfSpec.Round2iArc
