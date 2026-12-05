import Round2uBatch0935P0
import Round2uBatch0935P1
import Round2uBatch0935P2
import Round2uBatch0935P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0935S0N1536 : Budget r0935Packed 935 r0935Den 0 1536 765 := @join r0935Packed 935 r0935Den 0 768 768 48 717 r0935Part0 r0935Part1
private theorem r0935S1536N1172 : Budget r0935Packed 935 r0935Den 1536 1172 727 := @join r0935Packed 935 r0935Den 1536 768 404 702 25 r0935Part2 r0935Part3
private theorem r0935S0N2708 : Budget r0935Packed 935 r0935Den 0 2708 1492 := @join r0935Packed 935 r0935Den 0 1536 1172 765 727 r0935S0N1536 r0935S1536N1172
theorem r0935 : (∑ j : Row, |coeff 935 j|) ≤ 8/10^11 :=
  close_row 935 (p:=r0935Packed) (d:=r0935Den) (b:=1492) r0935Bits r0935Scale (by decide) r0935S0N2708
#print axioms r0935
end HopfSpec.MixedReport.FrozenRows.RowBatch
