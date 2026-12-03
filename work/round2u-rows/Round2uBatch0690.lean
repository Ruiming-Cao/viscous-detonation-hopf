import Round2uBatch0690P0
import Round2uBatch0690P1
import Round2uBatch0690P2
import Round2uBatch0690P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0690S0N1536 : Budget r0690Packed 690 r0690Den 0 1536 2644 := @join r0690Packed 690 r0690Den 0 768 768 304 2340 r0690Part0 r0690Part1
private theorem r0690S1536N1172 : Budget r0690Packed 690 r0690Den 1536 1172 2369 := @join r0690Packed 690 r0690Den 1536 768 404 2343 26 r0690Part2 r0690Part3
private theorem r0690S0N2708 : Budget r0690Packed 690 r0690Den 0 2708 5013 := @join r0690Packed 690 r0690Den 0 1536 1172 2644 2369 r0690S0N1536 r0690S1536N1172
theorem r0690 : (∑ j : Row, |coeff 690 j|) ≤ 8/10^11 :=
  close_row 690 (p:=r0690Packed) (d:=r0690Den) (b:=5013) r0690Bits r0690Scale (by decide) r0690S0N2708
#print axioms r0690
end HopfSpec.MixedReport.FrozenRows.RowBatch
