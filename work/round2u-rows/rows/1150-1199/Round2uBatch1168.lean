import Round2uBatch1168P0
import Round2uBatch1168P1
import Round2uBatch1168P2
import Round2uBatch1168P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1168S0N1536 : Budget r1168Packed 1168 r1168Den 0 1536 392 := @join r1168Packed 1168 r1168Den 0 768 768 48 344 r1168Part0 r1168Part1
private theorem r1168S1536N1172 : Budget r1168Packed 1168 r1168Den 1536 1172 630 := @join r1168Packed 1168 r1168Den 1536 768 404 605 25 r1168Part2 r1168Part3
private theorem r1168S0N2708 : Budget r1168Packed 1168 r1168Den 0 2708 1022 := @join r1168Packed 1168 r1168Den 0 1536 1172 392 630 r1168S0N1536 r1168S1536N1172
theorem r1168 : (∑ j : Row, |coeff 1168 j|) ≤ 8/10^11 :=
  close_row 1168 (p:=r1168Packed) (d:=r1168Den) (b:=1022) r1168Bits r1168Scale (by decide) r1168S0N2708
#print axioms r1168
end HopfSpec.MixedReport.FrozenRows.RowBatch
