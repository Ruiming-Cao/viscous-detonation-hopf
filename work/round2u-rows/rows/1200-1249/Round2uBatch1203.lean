import Round2uBatch1203P0
import Round2uBatch1203P1
import Round2uBatch1203P2
import Round2uBatch1203P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1203S0N1536 : Budget r1203Packed 1203 r1203Den 0 1536 448 := @join r1203Packed 1203 r1203Den 0 768 768 48 400 r1203Part0 r1203Part1
private theorem r1203S1536N1172 : Budget r1203Packed 1203 r1203Den 1536 1172 774 := @join r1203Packed 1203 r1203Den 1536 768 404 749 25 r1203Part2 r1203Part3
private theorem r1203S0N2708 : Budget r1203Packed 1203 r1203Den 0 2708 1222 := @join r1203Packed 1203 r1203Den 0 1536 1172 448 774 r1203S0N1536 r1203S1536N1172
theorem r1203 : (∑ j : Row, |coeff 1203 j|) ≤ 8/10^11 :=
  close_row 1203 (p:=r1203Packed) (d:=r1203Den) (b:=1222) r1203Bits r1203Scale (by decide) r1203S0N2708
#print axioms r1203
end HopfSpec.MixedReport.FrozenRows.RowBatch
