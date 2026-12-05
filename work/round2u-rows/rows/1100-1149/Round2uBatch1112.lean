import Round2uBatch1112P0
import Round2uBatch1112P1
import Round2uBatch1112P2
import Round2uBatch1112P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1112S0N1536 : Budget r1112Packed 1112 r1112Den 0 1536 427 := @join r1112Packed 1112 r1112Den 0 768 768 48 379 r1112Part0 r1112Part1
private theorem r1112S1536N1172 : Budget r1112Packed 1112 r1112Den 1536 1172 616 := @join r1112Packed 1112 r1112Den 1536 768 404 591 25 r1112Part2 r1112Part3
private theorem r1112S0N2708 : Budget r1112Packed 1112 r1112Den 0 2708 1043 := @join r1112Packed 1112 r1112Den 0 1536 1172 427 616 r1112S0N1536 r1112S1536N1172
theorem r1112 : (∑ j : Row, |coeff 1112 j|) ≤ 8/10^11 :=
  close_row 1112 (p:=r1112Packed) (d:=r1112Den) (b:=1043) r1112Bits r1112Scale (by decide) r1112S0N2708
#print axioms r1112
end HopfSpec.MixedReport.FrozenRows.RowBatch
