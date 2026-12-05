import Round2uBatch2378P0
import Round2uBatch2378P1
import Round2uBatch2378P2
import Round2uBatch2378P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2378S0N1536 : Budget r2378Packed 2378 r2378Den 0 1536 96 := @join r2378Packed 2378 r2378Den 0 768 768 48 48 r2378Part0 r2378Part1
private theorem r2378S1536N1172 : Budget r2378Packed 2378 r2378Den 1536 1172 1146 := @join r2378Packed 2378 r2378Den 1536 768 404 48 1098 r2378Part2 r2378Part3
private theorem r2378S0N2708 : Budget r2378Packed 2378 r2378Den 0 2708 1242 := @join r2378Packed 2378 r2378Den 0 1536 1172 96 1146 r2378S0N1536 r2378S1536N1172
theorem r2378 : (∑ j : Row, |coeff 2378 j|) ≤ 8/10^11 :=
  close_row 2378 (p:=r2378Packed) (d:=r2378Den) (b:=1242) r2378Bits r2378Scale (by decide) r2378S0N2708
#print axioms r2378
end HopfSpec.MixedReport.FrozenRows.RowBatch
