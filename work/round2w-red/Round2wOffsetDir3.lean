import Round2wOffset3G0
import Round2wOffset3G1
import Round2wOffset3G2
import Round2wOffset3G3
import Round2wFirstCertificate
noncomputable section
open Set
namespace HopfSpec.HotPoly.FirstOffsets
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def dir3 : Fin 16 → Curve := ![o3p00,o3p01,o3p02,o3p03,o3p04,o3p05,o3p06,o3p07,o3p08,o3p09,o3p10,o3p11,o3p12,o3p13,o3p14,o3p15]
theorem exit_tight3 : ∀ k : Fin 4, |endpointQ (dir3 15) 1 k-endpointQ (HotPoly.panel 15) 1 k-(1/10^10)*TransitionNodes.rawBlock 320 k 3| ≤ (1/10^21:ℚ) := by decide +kernel
theorem certificate3 : FirstOffsetCertificate 3 dir3 := by
  constructor
  · intro j; fin_cases j
    · exact o3p00_data
    · exact o3p01_data
    · exact o3p02_data
    · exact o3p03_data
    · exact o3p04_data
    · exact o3p05_data
    · exact o3p06_data
    · exact o3p07_data
    · exact o3p08_data
    · exact o3p09_data
    · exact o3p10_data
    · exact o3p11_data
    · exact o3p12_data
    · exact o3p13_data
    · exact o3p14_data
    · exact o3p15_data
  · intro j t ht; fin_cases j
    · exact o3p00_activation t ht
    · exact o3p01_activation t ht
    · exact o3p02_activation t ht
    · exact o3p03_activation t ht
    · exact o3p04_activation t ht
    · exact o3p05_activation t ht
    · exact o3p06_activation t ht
    · exact o3p07_activation t ht
    · exact o3p08_activation t ht
    · exact o3p09_activation t ht
    · exact o3p10_activation t ht
    · exact o3p11_activation t ht
    · exact o3p12_activation t ht
    · exact o3p13_activation t ht
    · exact o3p14_activation t ht
    · exact o3p15_activation t ht
  · decide +kernel
  · decide +kernel
  · exact fun k => (exit_tight3 k).trans (by norm_num)
end HopfSpec.HotPoly.FirstOffsets
