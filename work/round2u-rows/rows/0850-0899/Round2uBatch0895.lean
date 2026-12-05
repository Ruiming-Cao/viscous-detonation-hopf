import Round2uBatch0895P0
import Round2uBatch0895P1
import Round2uBatch0895P2
import Round2uBatch0895P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0895S0N1536 : Budget r0895Packed 895 r0895Den 0 1536 762 := @join r0895Packed 895 r0895Den 0 768 768 48 714 r0895Part0 r0895Part1
private theorem r0895S1536N1172 : Budget r0895Packed 895 r0895Den 1536 1172 756 := @join r0895Packed 895 r0895Den 1536 768 404 731 25 r0895Part2 r0895Part3
private theorem r0895S0N2708 : Budget r0895Packed 895 r0895Den 0 2708 1518 := @join r0895Packed 895 r0895Den 0 1536 1172 762 756 r0895S0N1536 r0895S1536N1172
theorem r0895 : (∑ j : Row, |coeff 895 j|) ≤ 8/10^11 :=
  close_row 895 (p:=r0895Packed) (d:=r0895Den) (b:=1518) r0895Bits r0895Scale (by decide) r0895S0N2708
#print axioms r0895
end HopfSpec.MixedReport.FrozenRows.RowBatch
