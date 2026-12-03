import Round2wOffset1G0
import Round2wOffset1G1
import Round2wOffset1G2
import Round2wOffset1G3
import Round2wFirstCertificate
noncomputable section
open Set
namespace HopfSpec.HotPoly.FirstOffsets
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def dir1 : Fin 16 → Curve := ![o1p00,o1p01,o1p02,o1p03,o1p04,o1p05,o1p06,o1p07,o1p08,o1p09,o1p10,o1p11,o1p12,o1p13,o1p14,o1p15]
theorem exit_tight1 : ∀ k : Fin 4, |endpointQ (dir1 15) 1 k-endpointQ (HotPoly.panel 15) 1 k-(1/10^10)*TransitionNodes.rawBlock 320 k 1| ≤ (1/10^21:ℚ) := by decide +kernel
theorem certificate1 : FirstOffsetCertificate 1 dir1 := by
  constructor
  · intro j; fin_cases j
    · exact o1p00_data
    · exact o1p01_data
    · exact o1p02_data
    · exact o1p03_data
    · exact o1p04_data
    · exact o1p05_data
    · exact o1p06_data
    · exact o1p07_data
    · exact o1p08_data
    · exact o1p09_data
    · exact o1p10_data
    · exact o1p11_data
    · exact o1p12_data
    · exact o1p13_data
    · exact o1p14_data
    · exact o1p15_data
  · intro j t ht; fin_cases j
    · exact o1p00_activation t ht
    · exact o1p01_activation t ht
    · exact o1p02_activation t ht
    · exact o1p03_activation t ht
    · exact o1p04_activation t ht
    · exact o1p05_activation t ht
    · exact o1p06_activation t ht
    · exact o1p07_activation t ht
    · exact o1p08_activation t ht
    · exact o1p09_activation t ht
    · exact o1p10_activation t ht
    · exact o1p11_activation t ht
    · exact o1p12_activation t ht
    · exact o1p13_activation t ht
    · exact o1p14_activation t ht
    · exact o1p15_activation t ht
  · decide +kernel
  · decide +kernel
  · exact fun k => (exit_tight1 k).trans (by norm_num)
end HopfSpec.HotPoly.FirstOffsets
