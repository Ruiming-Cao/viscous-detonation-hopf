import Round2uBatch2456P0
import Round2uBatch2456P1
import Round2uBatch2456P2
import Round2uBatch2456P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2456S0N1536 : Budget r2456Packed 2456 r2456Den 0 1536 96 := @join r2456Packed 2456 r2456Den 0 768 768 48 48 r2456Part0 r2456Part1
private theorem r2456S1536N1172 : Budget r2456Packed 2456 r2456Den 1536 1172 1132 := @join r2456Packed 2456 r2456Den 1536 768 404 48 1084 r2456Part2 r2456Part3
private theorem r2456S0N2708 : Budget r2456Packed 2456 r2456Den 0 2708 1228 := @join r2456Packed 2456 r2456Den 0 1536 1172 96 1132 r2456S0N1536 r2456S1536N1172
theorem r2456 : (∑ j : Row, |coeff 2456 j|) ≤ 8/10^11 :=
  close_row 2456 (p:=r2456Packed) (d:=r2456Den) (b:=1228) r2456Bits r2456Scale (by decide) r2456S0N2708
#print axioms r2456
end HopfSpec.MixedReport.FrozenRows.RowBatch
