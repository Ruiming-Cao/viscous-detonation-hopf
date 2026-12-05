import Round2uBatch2101P0
import Round2uBatch2101P1
import Round2uBatch2101P2
import Round2uBatch2101P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2101S0N1536 : Budget r2101Packed 2101 r2101Den 0 1536 96 := @join r2101Packed 2101 r2101Den 0 768 768 48 48 r2101Part0 r2101Part1
private theorem r2101S1536N1172 : Budget r2101Packed 2101 r2101Den 1536 1172 269 := @join r2101Packed 2101 r2101Den 1536 768 404 244 25 r2101Part2 r2101Part3
private theorem r2101S0N2708 : Budget r2101Packed 2101 r2101Den 0 2708 365 := @join r2101Packed 2101 r2101Den 0 1536 1172 96 269 r2101S0N1536 r2101S1536N1172
theorem r2101 : (∑ j : Row, |coeff 2101 j|) ≤ 8/10^11 :=
  close_row 2101 (p:=r2101Packed) (d:=r2101Den) (b:=365) r2101Bits r2101Scale (by decide) r2101S0N2708
#print axioms r2101
end HopfSpec.MixedReport.FrozenRows.RowBatch
