import Round2uBatch1390P0
import Round2uBatch1390P1
import Round2uBatch1390P2
import Round2uBatch1390P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1390S0N1536 : Budget r1390Packed 1390 r1390Den 0 1536 607 := @join r1390Packed 1390 r1390Den 0 768 768 48 559 r1390Part0 r1390Part1
private theorem r1390S1536N1172 : Budget r1390Packed 1390 r1390Den 1536 1172 2437 := @join r1390Packed 1390 r1390Den 1536 768 404 2411 26 r1390Part2 r1390Part3
private theorem r1390S0N2708 : Budget r1390Packed 1390 r1390Den 0 2708 3044 := @join r1390Packed 1390 r1390Den 0 1536 1172 607 2437 r1390S0N1536 r1390S1536N1172
theorem r1390 : (∑ j : Row, |coeff 1390 j|) ≤ 8/10^11 :=
  close_row 1390 (p:=r1390Packed) (d:=r1390Den) (b:=3044) r1390Bits r1390Scale (by decide) r1390S0N2708
#print axioms r1390
end HopfSpec.MixedReport.FrozenRows.RowBatch
