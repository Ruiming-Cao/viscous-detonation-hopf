import Round2uBatch1441P0
import Round2uBatch1441P1
import Round2uBatch1441P2
import Round2uBatch1441P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1441S0N1536 : Budget r1441Packed 1441 r1441Den 0 1536 281 := @join r1441Packed 1441 r1441Den 0 768 768 48 233 r1441Part0 r1441Part1
private theorem r1441S1536N1172 : Budget r1441Packed 1441 r1441Den 1536 1172 1375 := @join r1441Packed 1441 r1441Den 1536 768 404 1350 25 r1441Part2 r1441Part3
private theorem r1441S0N2708 : Budget r1441Packed 1441 r1441Den 0 2708 1656 := @join r1441Packed 1441 r1441Den 0 1536 1172 281 1375 r1441S0N1536 r1441S1536N1172
theorem r1441 : (∑ j : Row, |coeff 1441 j|) ≤ 8/10^11 :=
  close_row 1441 (p:=r1441Packed) (d:=r1441Den) (b:=1656) r1441Bits r1441Scale (by decide) r1441S0N2708
#print axioms r1441
end HopfSpec.MixedReport.FrozenRows.RowBatch
