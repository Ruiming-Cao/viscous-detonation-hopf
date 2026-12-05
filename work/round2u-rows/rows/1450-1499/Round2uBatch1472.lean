import Round2uBatch1472P0
import Round2uBatch1472P1
import Round2uBatch1472P2
import Round2uBatch1472P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1472S0N1536 : Budget r1472Packed 1472 r1472Den 0 1536 146 := @join r1472Packed 1472 r1472Den 0 768 768 48 98 r1472Part0 r1472Part1
private theorem r1472S1536N1172 : Budget r1472Packed 1472 r1472Den 1536 1172 639 := @join r1472Packed 1472 r1472Den 1536 768 404 614 25 r1472Part2 r1472Part3
private theorem r1472S0N2708 : Budget r1472Packed 1472 r1472Den 0 2708 785 := @join r1472Packed 1472 r1472Den 0 1536 1172 146 639 r1472S0N1536 r1472S1536N1172
theorem r1472 : (∑ j : Row, |coeff 1472 j|) ≤ 8/10^11 :=
  close_row 1472 (p:=r1472Packed) (d:=r1472Den) (b:=785) r1472Bits r1472Scale (by decide) r1472S0N2708
#print axioms r1472
end HopfSpec.MixedReport.FrozenRows.RowBatch
