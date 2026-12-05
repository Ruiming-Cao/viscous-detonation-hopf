import Round2uBatch0922P0
import Round2uBatch0922P1
import Round2uBatch0922P2
import Round2uBatch0922P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0922S0N1536 : Budget r0922Packed 922 r0922Den 0 1536 2097 := @join r0922Packed 922 r0922Den 0 768 768 48 2049 r0922Part0 r0922Part1
private theorem r0922S1536N1172 : Budget r0922Packed 922 r0922Den 1536 1172 2328 := @join r0922Packed 922 r0922Den 1536 768 404 2302 26 r0922Part2 r0922Part3
private theorem r0922S0N2708 : Budget r0922Packed 922 r0922Den 0 2708 4425 := @join r0922Packed 922 r0922Den 0 1536 1172 2097 2328 r0922S0N1536 r0922S1536N1172
theorem r0922 : (∑ j : Row, |coeff 922 j|) ≤ 8/10^11 :=
  close_row 922 (p:=r0922Packed) (d:=r0922Den) (b:=4425) r0922Bits r0922Scale (by decide) r0922S0N2708
#print axioms r0922
end HopfSpec.MixedReport.FrozenRows.RowBatch
