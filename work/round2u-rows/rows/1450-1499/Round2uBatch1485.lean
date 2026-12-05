import Round2uBatch1485P0
import Round2uBatch1485P1
import Round2uBatch1485P2
import Round2uBatch1485P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1485S0N1536 : Budget r1485Packed 1485 r1485Den 0 1536 222 := @join r1485Packed 1485 r1485Den 0 768 768 48 174 r1485Part0 r1485Part1
private theorem r1485S1536N1172 : Budget r1485Packed 1485 r1485Den 1536 1172 1338 := @join r1485Packed 1485 r1485Den 1536 768 404 1313 25 r1485Part2 r1485Part3
private theorem r1485S0N2708 : Budget r1485Packed 1485 r1485Den 0 2708 1560 := @join r1485Packed 1485 r1485Den 0 1536 1172 222 1338 r1485S0N1536 r1485S1536N1172
theorem r1485 : (∑ j : Row, |coeff 1485 j|) ≤ 8/10^11 :=
  close_row 1485 (p:=r1485Packed) (d:=r1485Den) (b:=1560) r1485Bits r1485Scale (by decide) r1485S0N2708
#print axioms r1485
end HopfSpec.MixedReport.FrozenRows.RowBatch
