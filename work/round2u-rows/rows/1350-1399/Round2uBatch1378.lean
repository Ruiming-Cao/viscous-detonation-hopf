import Round2uBatch1378P0
import Round2uBatch1378P1
import Round2uBatch1378P2
import Round2uBatch1378P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1378S0N1536 : Budget r1378Packed 1378 r1378Den 0 1536 733 := @join r1378Packed 1378 r1378Den 0 768 768 48 685 r1378Part0 r1378Part1
private theorem r1378S1536N1172 : Budget r1378Packed 1378 r1378Den 1536 1172 2205 := @join r1378Packed 1378 r1378Den 1536 768 404 2180 25 r1378Part2 r1378Part3
private theorem r1378S0N2708 : Budget r1378Packed 1378 r1378Den 0 2708 2938 := @join r1378Packed 1378 r1378Den 0 1536 1172 733 2205 r1378S0N1536 r1378S1536N1172
theorem r1378 : (∑ j : Row, |coeff 1378 j|) ≤ 8/10^11 :=
  close_row 1378 (p:=r1378Packed) (d:=r1378Den) (b:=2938) r1378Bits r1378Scale (by decide) r1378S0N2708
#print axioms r1378
end HopfSpec.MixedReport.FrozenRows.RowBatch
