import Round2iRow10B1Cache
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem order10_1_9 : cachedBase 10 1 9 = true ∧ ∀ j, cachedDir 10 1 j 9=true := by decide +kernel
theorem order10_1_10 : cachedBase 10 1 10 = true ∧ ∀ j, cachedDir 10 1 j 10=true := by decide +kernel
theorem order10_1_11 : cachedBase 10 1 11 = true ∧ ∀ j, cachedDir 10 1 j 11=true := by decide +kernel
theorem order10_1_12 : cachedBase 10 1 12 = true ∧ ∀ j, cachedDir 10 1 j 12=true := by decide +kernel
theorem order10_1_13 : cachedBase 10 1 13 = true ∧ ∀ j, cachedDir 10 1 j 13=true := by decide +kernel
theorem order10_1_14 : cachedBase 10 1 14 = true ∧ ∀ j, cachedDir 10 1 j 14=true := by decide +kernel
theorem order10_1_15 : cachedBase 10 1 15 = true ∧ ∀ j, cachedDir 10 1 j 15=true := by decide +kernel
theorem order10_1_16 : cachedBase 10 1 16 = true ∧ ∀ j, cachedDir 10 1 j 16=true := by decide +kernel
theorem order10_1_17 : cachedBase 10 1 17 = true ∧ ∀ j, cachedDir 10 1 j 17=true := by decide +kernel
end HopfSpec.Round2iArc
