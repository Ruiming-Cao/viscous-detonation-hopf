import Round2uBatch0756P0
import Round2uBatch0756P1
import Round2uBatch0756P2
import Round2uBatch0756P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0756S0N1536 : Budget r0756Packed 756 r0756Den 0 1536 643 := @join r0756Packed 756 r0756Den 0 768 768 63 580 r0756Part0 r0756Part1
private theorem r0756S1536N1172 : Budget r0756Packed 756 r0756Den 1536 1172 597 := @join r0756Packed 756 r0756Den 1536 768 404 572 25 r0756Part2 r0756Part3
private theorem r0756S0N2708 : Budget r0756Packed 756 r0756Den 0 2708 1240 := @join r0756Packed 756 r0756Den 0 1536 1172 643 597 r0756S0N1536 r0756S1536N1172
theorem r0756 : (∑ j : Row, |coeff 756 j|) ≤ 8/10^11 :=
  close_row 756 (p:=r0756Packed) (d:=r0756Den) (b:=1240) r0756Bits r0756Scale (by decide) r0756S0N2708
#print axioms r0756
end HopfSpec.MixedReport.FrozenRows.RowBatch
