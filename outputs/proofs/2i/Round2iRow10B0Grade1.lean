import Round2iRow10B0Cache
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem order10_0_9 : cachedBase 10 0 9 = true ∧ ∀ j, cachedDir 10 0 j 9=true := by decide +kernel
theorem order10_0_10 : cachedBase 10 0 10 = true ∧ ∀ j, cachedDir 10 0 j 10=true := by decide +kernel
theorem order10_0_11 : cachedBase 10 0 11 = true ∧ ∀ j, cachedDir 10 0 j 11=true := by decide +kernel
theorem order10_0_12 : cachedBase 10 0 12 = true ∧ ∀ j, cachedDir 10 0 j 12=true := by decide +kernel
theorem order10_0_13 : cachedBase 10 0 13 = true ∧ ∀ j, cachedDir 10 0 j 13=true := by decide +kernel
theorem order10_0_14 : cachedBase 10 0 14 = true ∧ ∀ j, cachedDir 10 0 j 14=true := by decide +kernel
theorem order10_0_15 : cachedBase 10 0 15 = true ∧ ∀ j, cachedDir 10 0 j 15=true := by decide +kernel
theorem order10_0_16 : cachedBase 10 0 16 = true ∧ ∀ j, cachedDir 10 0 j 16=true := by decide +kernel
end HopfSpec.Round2iArc
