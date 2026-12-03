import Round2wOffset0G0
import Round2wOffset0G1
import Round2wOffset0G2
import Round2wOffset0G3
import Round2wFirstCertificate
noncomputable section
open Set
namespace HopfSpec.HotPoly.FirstOffsets
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def dir0 : Fin 16 → Curve := ![o0p00,o0p01,o0p02,o0p03,o0p04,o0p05,o0p06,o0p07,o0p08,o0p09,o0p10,o0p11,o0p12,o0p13,o0p14,o0p15]
theorem exit_tight0 : ∀ k : Fin 4, |endpointQ (dir0 15) 1 k-endpointQ (HotPoly.panel 15) 1 k-(1/10^10)*TransitionNodes.rawBlock 320 k 0| ≤ (1/10^21:ℚ) := by decide +kernel
theorem certificate0 : FirstOffsetCertificate 0 dir0 := by
  constructor
  · intro j; fin_cases j
    · exact o0p00_data
    · exact o0p01_data
    · exact o0p02_data
    · exact o0p03_data
    · exact o0p04_data
    · exact o0p05_data
    · exact o0p06_data
    · exact o0p07_data
    · exact o0p08_data
    · exact o0p09_data
    · exact o0p10_data
    · exact o0p11_data
    · exact o0p12_data
    · exact o0p13_data
    · exact o0p14_data
    · exact o0p15_data
  · intro j t ht; fin_cases j
    · exact o0p00_activation t ht
    · exact o0p01_activation t ht
    · exact o0p02_activation t ht
    · exact o0p03_activation t ht
    · exact o0p04_activation t ht
    · exact o0p05_activation t ht
    · exact o0p06_activation t ht
    · exact o0p07_activation t ht
    · exact o0p08_activation t ht
    · exact o0p09_activation t ht
    · exact o0p10_activation t ht
    · exact o0p11_activation t ht
    · exact o0p12_activation t ht
    · exact o0p13_activation t ht
    · exact o0p14_activation t ht
    · exact o0p15_activation t ht
  · decide +kernel
  · decide +kernel
  · exact fun k => (exit_tight0 k).trans (by norm_num)
end HopfSpec.HotPoly.FirstOffsets
