import Round2uBatch0912P0
import Round2uBatch0912P1
import Round2uBatch0912P2
import Round2uBatch0912P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0912S0N1536 : Budget r0912Packed 912 r0912Den 0 1536 530 := @join r0912Packed 912 r0912Den 0 768 768 48 482 r0912Part0 r0912Part1
private theorem r0912S1536N1172 : Budget r0912Packed 912 r0912Den 1536 1172 617 := @join r0912Packed 912 r0912Den 1536 768 404 592 25 r0912Part2 r0912Part3
private theorem r0912S0N2708 : Budget r0912Packed 912 r0912Den 0 2708 1147 := @join r0912Packed 912 r0912Den 0 1536 1172 530 617 r0912S0N1536 r0912S1536N1172
theorem r0912 : (∑ j : Row, |coeff 912 j|) ≤ 8/10^11 :=
  close_row 912 (p:=r0912Packed) (d:=r0912Den) (b:=1147) r0912Bits r0912Scale (by decide) r0912S0N2708
#print axioms r0912
end HopfSpec.MixedReport.FrozenRows.RowBatch
