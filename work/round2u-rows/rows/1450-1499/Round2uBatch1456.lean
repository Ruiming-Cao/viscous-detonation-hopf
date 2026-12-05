import Round2uBatch1456P0
import Round2uBatch1456P1
import Round2uBatch1456P2
import Round2uBatch1456P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1456S0N1536 : Budget r1456Packed 1456 r1456Den 0 1536 167 := @join r1456Packed 1456 r1456Den 0 768 768 48 119 r1456Part0 r1456Part1
private theorem r1456S1536N1172 : Budget r1456Packed 1456 r1456Den 1536 1172 610 := @join r1456Packed 1456 r1456Den 1536 768 404 585 25 r1456Part2 r1456Part3
private theorem r1456S0N2708 : Budget r1456Packed 1456 r1456Den 0 2708 777 := @join r1456Packed 1456 r1456Den 0 1536 1172 167 610 r1456S0N1536 r1456S1536N1172
theorem r1456 : (∑ j : Row, |coeff 1456 j|) ≤ 8/10^11 :=
  close_row 1456 (p:=r1456Packed) (d:=r1456Den) (b:=777) r1456Bits r1456Scale (by decide) r1456S0N2708
#print axioms r1456
end HopfSpec.MixedReport.FrozenRows.RowBatch
