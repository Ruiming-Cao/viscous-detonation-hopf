import Round2iRow12B0Cache
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem order12_0_0 : cachedBase 12 0 0 = true ∧ ∀ j, cachedDir 12 0 j 0=true := by decide +kernel
theorem order12_0_1 : cachedBase 12 0 1 = true ∧ ∀ j, cachedDir 12 0 j 1=true := by decide +kernel
theorem order12_0_2 : cachedBase 12 0 2 = true ∧ ∀ j, cachedDir 12 0 j 2=true := by decide +kernel
theorem order12_0_3 : cachedBase 12 0 3 = true ∧ ∀ j, cachedDir 12 0 j 3=true := by decide +kernel
theorem order12_0_4 : cachedBase 12 0 4 = true ∧ ∀ j, cachedDir 12 0 j 4=true := by decide +kernel
theorem order12_0_5 : cachedBase 12 0 5 = true ∧ ∀ j, cachedDir 12 0 j 5=true := by decide +kernel
theorem order12_0_6 : cachedBase 12 0 6 = true ∧ ∀ j, cachedDir 12 0 j 6=true := by decide +kernel
theorem order12_0_7 : cachedBase 12 0 7 = true ∧ ∀ j, cachedDir 12 0 j 7=true := by decide +kernel
theorem order12_0_8 : cachedBase 12 0 8 = true ∧ ∀ j, cachedDir 12 0 j 8=true := by decide +kernel
end HopfSpec.Round2iArc
