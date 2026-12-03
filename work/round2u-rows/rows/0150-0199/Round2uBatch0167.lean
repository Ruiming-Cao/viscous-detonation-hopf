import Round2uBatch0167P0
import Round2uBatch0167P1
import Round2uBatch0167P2
import Round2uBatch0167P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0167S0N1536 : Budget r0167Packed 167 r0167Den 0 1536 1360 := @join r0167Packed 167 r0167Den 0 768 768 626 734 r0167Part0 r0167Part1
private theorem r0167S1536N1172 : Budget r0167Packed 167 r0167Den 1536 1172 816 := @join r0167Packed 167 r0167Den 1536 768 404 791 25 r0167Part2 r0167Part3
private theorem r0167S0N2708 : Budget r0167Packed 167 r0167Den 0 2708 2176 := @join r0167Packed 167 r0167Den 0 1536 1172 1360 816 r0167S0N1536 r0167S1536N1172
theorem r0167 : (∑ j : Row, |coeff 167 j|) ≤ 8/10^11 :=
  close_row 167 (p:=r0167Packed) (d:=r0167Den) (b:=2176) r0167Bits r0167Scale (by decide) r0167S0N2708
#print axioms r0167
end HopfSpec.MixedReport.FrozenRows.RowBatch
