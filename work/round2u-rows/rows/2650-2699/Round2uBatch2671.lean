import Round2uBatch2671P0
import Round2uBatch2671P1
import Round2uBatch2671P2
import Round2uBatch2671P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2671S0N1536 : Budget r2671Packed 2671 r2671Den 0 1536 96 := @join r2671Packed 2671 r2671Den 0 768 768 48 48 r2671Part0 r2671Part1
private theorem r2671S1536N1172 : Budget r2671Packed 2671 r2671Den 1536 1172 1091 := @join r2671Packed 2671 r2671Den 1536 768 404 48 1043 r2671Part2 r2671Part3
private theorem r2671S0N2708 : Budget r2671Packed 2671 r2671Den 0 2708 1187 := @join r2671Packed 2671 r2671Den 0 1536 1172 96 1091 r2671S0N1536 r2671S1536N1172
theorem r2671 : (∑ j : Row, |coeff 2671 j|) ≤ 8/10^11 :=
  close_row 2671 (p:=r2671Packed) (d:=r2671Den) (b:=1187) r2671Bits r2671Scale (by decide) r2671S0N2708
#print axioms r2671
end HopfSpec.MixedReport.FrozenRows.RowBatch
