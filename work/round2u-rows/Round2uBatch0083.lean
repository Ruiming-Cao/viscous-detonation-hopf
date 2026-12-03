import Round2uBatch0083P0
import Round2uBatch0083P1
import Round2uBatch0083P2
import Round2uBatch0083P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0083S0N1536 : Budget r0083Packed 83 r0083Den 0 1536 1461 := @join r0083Packed 83 r0083Den 0 768 768 702 759 r0083Part0 r0083Part1
private theorem r0083S1536N1172 : Budget r0083Packed 83 r0083Den 1536 1172 794 := @join r0083Packed 83 r0083Den 1536 768 404 769 25 r0083Part2 r0083Part3
private theorem r0083S0N2708 : Budget r0083Packed 83 r0083Den 0 2708 2255 := @join r0083Packed 83 r0083Den 0 1536 1172 1461 794 r0083S0N1536 r0083S1536N1172
theorem r0083 : (∑ j : Row, |coeff 83 j|) ≤ 8/10^11 :=
  close_row 83 (p:=r0083Packed) (d:=r0083Den) (b:=2255) r0083Bits r0083Scale (by decide) r0083S0N2708
#print axioms r0083
end HopfSpec.MixedReport.FrozenRows.RowBatch
