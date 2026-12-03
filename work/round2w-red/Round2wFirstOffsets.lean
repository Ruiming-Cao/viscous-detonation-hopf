import Round2wOffsetDir0
import Round2wOffsetDir1
import Round2wOffsetDir2
import Round2wOffsetDir3
namespace HopfSpec.HotPoly.FirstOffsets
noncomputable def panel : Fin 4 → Fin 16 → Curve := ![dir0,dir1,dir2,dir3]
theorem certificate (l : Fin 4) : FirstOffsetCertificate l (panel l) := by
  fin_cases l
  · exact certificate0
  · exact certificate1
  · exact certificate2
  · exact certificate3
theorem exit_tight (l k : Fin 4) : |endpointQ (panel l 15) 1 k-endpointQ (HotPoly.panel 15) 1 k-(1/10^10)*TransitionNodes.rawBlock 320 k l| ≤ (1/10^21:ℚ) := by
  fin_cases l
  · exact exit_tight0 k
  · exact exit_tight1 k
  · exact exit_tight2 k
  · exact exit_tight3 k
end HopfSpec.HotPoly.FirstOffsets
