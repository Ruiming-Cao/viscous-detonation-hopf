import Round2uBatch1637P0
import Round2uBatch1637P1
import Round2uBatch1637P2
import Round2uBatch1637P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1637S0N1536 : Budget r1637Packed 1637 r1637Den 0 1536 96 := @join r1637Packed 1637 r1637Den 0 768 768 48 48 r1637Part0 r1637Part1
private theorem r1637S1536N1172 : Budget r1637Packed 1637 r1637Den 1536 1172 1187 := @join r1637Packed 1637 r1637Den 1536 768 404 1162 25 r1637Part2 r1637Part3
private theorem r1637S0N2708 : Budget r1637Packed 1637 r1637Den 0 2708 1283 := @join r1637Packed 1637 r1637Den 0 1536 1172 96 1187 r1637S0N1536 r1637S1536N1172
theorem r1637 : (∑ j : Row, |coeff 1637 j|) ≤ 8/10^11 :=
  close_row 1637 (p:=r1637Packed) (d:=r1637Den) (b:=1283) r1637Bits r1637Scale (by decide) r1637S0N2708
#print axioms r1637
end HopfSpec.MixedReport.FrozenRows.RowBatch
