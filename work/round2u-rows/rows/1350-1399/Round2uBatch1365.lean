import Round2uBatch1365P0
import Round2uBatch1365P1
import Round2uBatch1365P2
import Round2uBatch1365P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1365S0N1536 : Budget r1365Packed 1365 r1365Den 0 1536 447 := @join r1365Packed 1365 r1365Den 0 768 768 48 399 r1365Part0 r1365Part1
private theorem r1365S1536N1172 : Budget r1365Packed 1365 r1365Den 1536 1172 1399 := @join r1365Packed 1365 r1365Den 1536 768 404 1374 25 r1365Part2 r1365Part3
private theorem r1365S0N2708 : Budget r1365Packed 1365 r1365Den 0 2708 1846 := @join r1365Packed 1365 r1365Den 0 1536 1172 447 1399 r1365S0N1536 r1365S1536N1172
theorem r1365 : (∑ j : Row, |coeff 1365 j|) ≤ 8/10^11 :=
  close_row 1365 (p:=r1365Packed) (d:=r1365Den) (b:=1846) r1365Bits r1365Scale (by decide) r1365S0N2708
#print axioms r1365
end HopfSpec.MixedReport.FrozenRows.RowBatch
