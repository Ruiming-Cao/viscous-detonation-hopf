import Round2uBatch2026P0
import Round2uBatch2026P1
import Round2uBatch2026P2
import Round2uBatch2026P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2026S0N1536 : Budget r2026Packed 2026 r2026Den 0 1536 96 := @join r2026Packed 2026 r2026Den 0 768 768 48 48 r2026Part0 r2026Part1
private theorem r2026S1536N1172 : Budget r2026Packed 2026 r2026Den 1536 1172 746 := @join r2026Packed 2026 r2026Den 1536 768 404 720 26 r2026Part2 r2026Part3
private theorem r2026S0N2708 : Budget r2026Packed 2026 r2026Den 0 2708 842 := @join r2026Packed 2026 r2026Den 0 1536 1172 96 746 r2026S0N1536 r2026S1536N1172
theorem r2026 : (∑ j : Row, |coeff 2026 j|) ≤ 8/10^11 :=
  close_row 2026 (p:=r2026Packed) (d:=r2026Den) (b:=842) r2026Bits r2026Scale (by decide) r2026S0N2708
#print axioms r2026
end HopfSpec.MixedReport.FrozenRows.RowBatch
