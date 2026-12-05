import Round2uBatch1078P0
import Round2uBatch1078P1
import Round2uBatch1078P2
import Round2uBatch1078P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1078S0N1536 : Budget r1078Packed 1078 r1078Den 0 1536 1567 := @join r1078Packed 1078 r1078Den 0 768 768 48 1519 r1078Part0 r1078Part1
private theorem r1078S1536N1172 : Budget r1078Packed 1078 r1078Den 1536 1172 2401 := @join r1078Packed 1078 r1078Den 1536 768 404 2375 26 r1078Part2 r1078Part3
private theorem r1078S0N2708 : Budget r1078Packed 1078 r1078Den 0 2708 3968 := @join r1078Packed 1078 r1078Den 0 1536 1172 1567 2401 r1078S0N1536 r1078S1536N1172
theorem r1078 : (∑ j : Row, |coeff 1078 j|) ≤ 8/10^11 :=
  close_row 1078 (p:=r1078Packed) (d:=r1078Den) (b:=3968) r1078Bits r1078Scale (by decide) r1078S0N2708
#print axioms r1078
end HopfSpec.MixedReport.FrozenRows.RowBatch
