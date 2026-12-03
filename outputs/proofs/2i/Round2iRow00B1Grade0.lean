import Round2iRow00B1Cache
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem order0_1_0 : cachedBase 0 1 0 = true ∧ ∀ j, cachedDir 0 1 j 0=true := by decide +kernel
theorem order0_1_1 : cachedBase 0 1 1 = true ∧ ∀ j, cachedDir 0 1 j 1=true := by decide +kernel
theorem order0_1_2 : cachedBase 0 1 2 = true ∧ ∀ j, cachedDir 0 1 j 2=true := by decide +kernel
theorem order0_1_3 : cachedBase 0 1 3 = true ∧ ∀ j, cachedDir 0 1 j 3=true := by decide +kernel
theorem order0_1_4 : cachedBase 0 1 4 = true ∧ ∀ j, cachedDir 0 1 j 4=true := by decide +kernel
theorem order0_1_5 : cachedBase 0 1 5 = true ∧ ∀ j, cachedDir 0 1 j 5=true := by decide +kernel
theorem order0_1_6 : cachedBase 0 1 6 = true ∧ ∀ j, cachedDir 0 1 j 6=true := by decide +kernel
theorem order0_1_7 : cachedBase 0 1 7 = true ∧ ∀ j, cachedDir 0 1 j 7=true := by decide +kernel
theorem order0_1_8 : cachedBase 0 1 8 = true ∧ ∀ j, cachedDir 0 1 j 8=true := by decide +kernel
end HopfSpec.Round2iArc
