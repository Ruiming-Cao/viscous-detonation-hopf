import Round2uBatch1141P0
import Round2uBatch1141P1
import Round2uBatch1141P2
import Round2uBatch1141P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1141S0N1536 : Budget r1141Packed 1141 r1141Den 0 1536 901 := @join r1141Packed 1141 r1141Den 0 768 768 48 853 r1141Part0 r1141Part1
private theorem r1141S1536N1172 : Budget r1141Packed 1141 r1141Den 1536 1172 1440 := @join r1141Packed 1141 r1141Den 1536 768 404 1415 25 r1141Part2 r1141Part3
private theorem r1141S0N2708 : Budget r1141Packed 1141 r1141Den 0 2708 2341 := @join r1141Packed 1141 r1141Den 0 1536 1172 901 1440 r1141S0N1536 r1141S1536N1172
theorem r1141 : (∑ j : Row, |coeff 1141 j|) ≤ 8/10^11 :=
  close_row 1141 (p:=r1141Packed) (d:=r1141Den) (b:=2341) r1141Bits r1141Scale (by decide) r1141S0N2708
#print axioms r1141
end HopfSpec.MixedReport.FrozenRows.RowBatch
