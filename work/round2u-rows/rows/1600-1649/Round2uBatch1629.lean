import Round2uBatch1629P0
import Round2uBatch1629P1
import Round2uBatch1629P2
import Round2uBatch1629P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1629S0N1536 : Budget r1629Packed 1629 r1629Den 0 1536 96 := @join r1629Packed 1629 r1629Den 0 768 768 48 48 r1629Part0 r1629Part1
private theorem r1629S1536N1172 : Budget r1629Packed 1629 r1629Den 1536 1172 1178 := @join r1629Packed 1629 r1629Den 1536 768 404 1153 25 r1629Part2 r1629Part3
private theorem r1629S0N2708 : Budget r1629Packed 1629 r1629Den 0 2708 1274 := @join r1629Packed 1629 r1629Den 0 1536 1172 96 1178 r1629S0N1536 r1629S1536N1172
theorem r1629 : (∑ j : Row, |coeff 1629 j|) ≤ 8/10^11 :=
  close_row 1629 (p:=r1629Packed) (d:=r1629Den) (b:=1274) r1629Bits r1629Scale (by decide) r1629S0N2708
#print axioms r1629
end HopfSpec.MixedReport.FrozenRows.RowBatch
