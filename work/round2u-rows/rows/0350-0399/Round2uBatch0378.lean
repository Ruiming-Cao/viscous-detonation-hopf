import Round2uBatch0378P0
import Round2uBatch0378P1
import Round2uBatch0378P2
import Round2uBatch0378P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0378S0N1536 : Budget r0378Packed 378 r0378Den 0 1536 3676 := @join r0378Packed 378 r0378Den 0 768 768 1205 2471 r0378Part0 r0378Part1
private theorem r0378S1536N1172 : Budget r0378Packed 378 r0378Den 1536 1172 2477 := @join r0378Packed 378 r0378Den 1536 768 404 2452 25 r0378Part2 r0378Part3
private theorem r0378S0N2708 : Budget r0378Packed 378 r0378Den 0 2708 6153 := @join r0378Packed 378 r0378Den 0 1536 1172 3676 2477 r0378S0N1536 r0378S1536N1172
theorem r0378 : (∑ j : Row, |coeff 378 j|) ≤ 8/10^11 :=
  close_row 378 (p:=r0378Packed) (d:=r0378Den) (b:=6153) r0378Bits r0378Scale (by decide) r0378S0N2708
#print axioms r0378
end HopfSpec.MixedReport.FrozenRows.RowBatch
