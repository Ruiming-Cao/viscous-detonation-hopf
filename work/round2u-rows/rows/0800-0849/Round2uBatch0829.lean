import Round2uBatch0829P0
import Round2uBatch0829P1
import Round2uBatch0829P2
import Round2uBatch0829P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0829S0N1536 : Budget r0829Packed 829 r0829Den 0 1536 1309 := @join r0829Packed 829 r0829Den 0 768 768 48 1261 r0829Part0 r0829Part1
private theorem r0829S1536N1172 : Budget r0829Packed 829 r0829Den 1536 1172 1316 := @join r0829Packed 829 r0829Den 1536 768 404 1291 25 r0829Part2 r0829Part3
private theorem r0829S0N2708 : Budget r0829Packed 829 r0829Den 0 2708 2625 := @join r0829Packed 829 r0829Den 0 1536 1172 1309 1316 r0829S0N1536 r0829S1536N1172
theorem r0829 : (∑ j : Row, |coeff 829 j|) ≤ 8/10^11 :=
  close_row 829 (p:=r0829Packed) (d:=r0829Den) (b:=2625) r0829Bits r0829Scale (by decide) r0829S0N2708
#print axioms r0829
end HopfSpec.MixedReport.FrozenRows.RowBatch
