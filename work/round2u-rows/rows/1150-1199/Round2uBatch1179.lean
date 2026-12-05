import Round2uBatch1179P0
import Round2uBatch1179P1
import Round2uBatch1179P2
import Round2uBatch1179P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1179S0N1536 : Budget r1179Packed 1179 r1179Den 0 1536 472 := @join r1179Packed 1179 r1179Den 0 768 768 48 424 r1179Part0 r1179Part1
private theorem r1179S1536N1172 : Budget r1179Packed 1179 r1179Den 1536 1172 770 := @join r1179Packed 1179 r1179Den 1536 768 404 745 25 r1179Part2 r1179Part3
private theorem r1179S0N2708 : Budget r1179Packed 1179 r1179Den 0 2708 1242 := @join r1179Packed 1179 r1179Den 0 1536 1172 472 770 r1179S0N1536 r1179S1536N1172
theorem r1179 : (∑ j : Row, |coeff 1179 j|) ≤ 8/10^11 :=
  close_row 1179 (p:=r1179Packed) (d:=r1179Den) (b:=1242) r1179Bits r1179Scale (by decide) r1179S0N2708
#print axioms r1179
end HopfSpec.MixedReport.FrozenRows.RowBatch
