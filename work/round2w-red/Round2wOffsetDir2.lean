import Round2wOffset2G0
import Round2wOffset2G1
import Round2wOffset2G2
import Round2wOffset2G3
import Round2wFirstCertificate
noncomputable section
open Set
namespace HopfSpec.HotPoly.FirstOffsets
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def dir2 : Fin 16 → Curve := ![o2p00,o2p01,o2p02,o2p03,o2p04,o2p05,o2p06,o2p07,o2p08,o2p09,o2p10,o2p11,o2p12,o2p13,o2p14,o2p15]
theorem exit_tight2 : ∀ k : Fin 4, |endpointQ (dir2 15) 1 k-endpointQ (HotPoly.panel 15) 1 k-(1/10^10)*TransitionNodes.rawBlock 320 k 2| ≤ (1/10^21:ℚ) := by decide +kernel
theorem certificate2 : FirstOffsetCertificate 2 dir2 := by
  constructor
  · intro j; fin_cases j
    · exact o2p00_data
    · exact o2p01_data
    · exact o2p02_data
    · exact o2p03_data
    · exact o2p04_data
    · exact o2p05_data
    · exact o2p06_data
    · exact o2p07_data
    · exact o2p08_data
    · exact o2p09_data
    · exact o2p10_data
    · exact o2p11_data
    · exact o2p12_data
    · exact o2p13_data
    · exact o2p14_data
    · exact o2p15_data
  · intro j t ht; fin_cases j
    · exact o2p00_activation t ht
    · exact o2p01_activation t ht
    · exact o2p02_activation t ht
    · exact o2p03_activation t ht
    · exact o2p04_activation t ht
    · exact o2p05_activation t ht
    · exact o2p06_activation t ht
    · exact o2p07_activation t ht
    · exact o2p08_activation t ht
    · exact o2p09_activation t ht
    · exact o2p10_activation t ht
    · exact o2p11_activation t ht
    · exact o2p12_activation t ht
    · exact o2p13_activation t ht
    · exact o2p14_activation t ht
    · exact o2p15_activation t ht
  · decide +kernel
  · decide +kernel
  · exact fun k => (exit_tight2 k).trans (by norm_num)
end HopfSpec.HotPoly.FirstOffsets
