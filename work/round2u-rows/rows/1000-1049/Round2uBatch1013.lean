import Round2uBatch1013P0
import Round2uBatch1013P1
import Round2uBatch1013P2
import Round2uBatch1013P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1013S0N1536 : Budget r1013Packed 1013 r1013Den 0 1536 1046 := @join r1013Packed 1013 r1013Den 0 768 768 48 998 r1013Part0 r1013Part1
private theorem r1013S1536N1172 : Budget r1013Packed 1013 r1013Den 1536 1172 1377 := @join r1013Packed 1013 r1013Den 1536 768 404 1352 25 r1013Part2 r1013Part3
private theorem r1013S0N2708 : Budget r1013Packed 1013 r1013Den 0 2708 2423 := @join r1013Packed 1013 r1013Den 0 1536 1172 1046 1377 r1013S0N1536 r1013S1536N1172
theorem r1013 : (∑ j : Row, |coeff 1013 j|) ≤ 8/10^11 :=
  close_row 1013 (p:=r1013Packed) (d:=r1013Den) (b:=2423) r1013Bits r1013Scale (by decide) r1013S0N2708
#print axioms r1013
end HopfSpec.MixedReport.FrozenRows.RowBatch
