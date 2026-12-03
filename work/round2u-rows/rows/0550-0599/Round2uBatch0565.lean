import Round2uBatch0565P0
import Round2uBatch0565P1
import Round2uBatch0565P2
import Round2uBatch0565P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0565S0N1536 : Budget r0565Packed 565 r0565Den 0 1536 1743 := @join r0565Packed 565 r0565Den 0 768 768 401 1342 r0565Part0 r0565Part1
private theorem r0565S1536N1172 : Budget r0565Packed 565 r0565Den 1536 1172 1365 := @join r0565Packed 565 r0565Den 1536 768 404 1340 25 r0565Part2 r0565Part3
private theorem r0565S0N2708 : Budget r0565Packed 565 r0565Den 0 2708 3108 := @join r0565Packed 565 r0565Den 0 1536 1172 1743 1365 r0565S0N1536 r0565S1536N1172
theorem r0565 : (∑ j : Row, |coeff 565 j|) ≤ 8/10^11 :=
  close_row 565 (p:=r0565Packed) (d:=r0565Den) (b:=3108) r0565Bits r0565Scale (by decide) r0565S0N2708
#print axioms r0565
end HopfSpec.MixedReport.FrozenRows.RowBatch
