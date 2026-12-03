import Round2uBatch0183P0
import Round2uBatch0183P1
import Round2uBatch0183P2
import Round2uBatch0183P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0183S0N1536 : Budget r0183Packed 183 r0183Den 0 1536 1345 := @join r0183Packed 183 r0183Den 0 768 768 621 724 r0183Part0 r0183Part1
private theorem r0183S1536N1172 : Budget r0183Packed 183 r0183Den 1536 1172 753 := @join r0183Packed 183 r0183Den 1536 768 404 728 25 r0183Part2 r0183Part3
private theorem r0183S0N2708 : Budget r0183Packed 183 r0183Den 0 2708 2098 := @join r0183Packed 183 r0183Den 0 1536 1172 1345 753 r0183S0N1536 r0183S1536N1172
theorem r0183 : (∑ j : Row, |coeff 183 j|) ≤ 8/10^11 :=
  close_row 183 (p:=r0183Packed) (d:=r0183Den) (b:=2098) r0183Bits r0183Scale (by decide) r0183S0N2708
#print axioms r0183
end HopfSpec.MixedReport.FrozenRows.RowBatch
