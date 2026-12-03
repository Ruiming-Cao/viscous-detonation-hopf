import Round2uBatch0748P0
import Round2uBatch0748P1
import Round2uBatch0748P2
import Round2uBatch0748P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0748S0N1536 : Budget r0748Packed 748 r0748Den 0 1536 634 := @join r0748Packed 748 r0748Den 0 768 768 67 567 r0748Part0 r0748Part1
private theorem r0748S1536N1172 : Budget r0748Packed 748 r0748Den 1536 1172 589 := @join r0748Packed 748 r0748Den 1536 768 404 564 25 r0748Part2 r0748Part3
private theorem r0748S0N2708 : Budget r0748Packed 748 r0748Den 0 2708 1223 := @join r0748Packed 748 r0748Den 0 1536 1172 634 589 r0748S0N1536 r0748S1536N1172
theorem r0748 : (∑ j : Row, |coeff 748 j|) ≤ 8/10^11 :=
  close_row 748 (p:=r0748Packed) (d:=r0748Den) (b:=1223) r0748Bits r0748Scale (by decide) r0748S0N2708
#print axioms r0748
end HopfSpec.MixedReport.FrozenRows.RowBatch
