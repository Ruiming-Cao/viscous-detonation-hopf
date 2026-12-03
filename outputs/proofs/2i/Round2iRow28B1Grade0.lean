import Round2iRow28B1Cache
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem order28_1_0 : cachedBase 28 1 0 = true ∧ ∀ j, cachedDir 28 1 j 0=true := by decide +kernel
theorem order28_1_1 : cachedBase 28 1 1 = true ∧ ∀ j, cachedDir 28 1 j 1=true := by decide +kernel
theorem order28_1_2 : cachedBase 28 1 2 = true ∧ ∀ j, cachedDir 28 1 j 2=true := by decide +kernel
theorem order28_1_3 : cachedBase 28 1 3 = true ∧ ∀ j, cachedDir 28 1 j 3=true := by decide +kernel
theorem order28_1_4 : cachedBase 28 1 4 = true ∧ ∀ j, cachedDir 28 1 j 4=true := by decide +kernel
theorem order28_1_5 : cachedBase 28 1 5 = true ∧ ∀ j, cachedDir 28 1 j 5=true := by decide +kernel
theorem order28_1_6 : cachedBase 28 1 6 = true ∧ ∀ j, cachedDir 28 1 j 6=true := by decide +kernel
theorem order28_1_7 : cachedBase 28 1 7 = true ∧ ∀ j, cachedDir 28 1 j 7=true := by decide +kernel
theorem order28_1_8 : cachedBase 28 1 8 = true ∧ ∀ j, cachedDir 28 1 j 8=true := by decide +kernel
end HopfSpec.Round2iArc
