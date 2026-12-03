import Round2uBatch0598P0
import Round2uBatch0598P1
import Round2uBatch0598P2
import Round2uBatch0598P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0598S0N1536 : Budget r0598Packed 598 r0598Den 0 1536 2968 := @join r0598Packed 598 r0598Den 0 768 768 574 2394 r0598Part0 r0598Part1
private theorem r0598S1536N1172 : Budget r0598Packed 598 r0598Den 1536 1172 2374 := @join r0598Packed 598 r0598Den 1536 768 404 2349 25 r0598Part2 r0598Part3
private theorem r0598S0N2708 : Budget r0598Packed 598 r0598Den 0 2708 5342 := @join r0598Packed 598 r0598Den 0 1536 1172 2968 2374 r0598S0N1536 r0598S1536N1172
theorem r0598 : (∑ j : Row, |coeff 598 j|) ≤ 8/10^11 :=
  close_row 598 (p:=r0598Packed) (d:=r0598Den) (b:=5342) r0598Bits r0598Scale (by decide) r0598S0N2708
#print axioms r0598
end HopfSpec.MixedReport.FrozenRows.RowBatch
