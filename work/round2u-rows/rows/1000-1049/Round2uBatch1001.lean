import Round2uBatch1001P0
import Round2uBatch1001P1
import Round2uBatch1001P2
import Round2uBatch1001P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1001S0N1536 : Budget r1001Packed 1001 r1001Den 0 1536 973 := @join r1001Packed 1001 r1001Den 0 768 768 48 925 r1001Part0 r1001Part1
private theorem r1001S1536N1172 : Budget r1001Packed 1001 r1001Den 1536 1172 1463 := @join r1001Packed 1001 r1001Den 1536 768 404 1438 25 r1001Part2 r1001Part3
private theorem r1001S0N2708 : Budget r1001Packed 1001 r1001Den 0 2708 2436 := @join r1001Packed 1001 r1001Den 0 1536 1172 973 1463 r1001S0N1536 r1001S1536N1172
theorem r1001 : (∑ j : Row, |coeff 1001 j|) ≤ 8/10^11 :=
  close_row 1001 (p:=r1001Packed) (d:=r1001Den) (b:=2436) r1001Bits r1001Scale (by decide) r1001S0N2708
#print axioms r1001
end HopfSpec.MixedReport.FrozenRows.RowBatch
