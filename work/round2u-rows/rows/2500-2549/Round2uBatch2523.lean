import Round2uBatch2523P0
import Round2uBatch2523P1
import Round2uBatch2523P2
import Round2uBatch2523P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2523S0N1536 : Budget r2523Packed 2523 r2523Den 0 1536 96 := @join r2523Packed 2523 r2523Den 0 768 768 48 48 r2523Part0 r2523Part1
private theorem r2523S1536N1172 : Budget r2523Packed 2523 r2523Den 1536 1172 1361 := @join r2523Packed 2523 r2523Den 1536 768 404 48 1313 r2523Part2 r2523Part3
private theorem r2523S0N2708 : Budget r2523Packed 2523 r2523Den 0 2708 1457 := @join r2523Packed 2523 r2523Den 0 1536 1172 96 1361 r2523S0N1536 r2523S1536N1172
theorem r2523 : (∑ j : Row, |coeff 2523 j|) ≤ 8/10^11 :=
  close_row 2523 (p:=r2523Packed) (d:=r2523Den) (b:=1457) r2523Bits r2523Scale (by decide) r2523S0N2708
#print axioms r2523
end HopfSpec.MixedReport.FrozenRows.RowBatch
