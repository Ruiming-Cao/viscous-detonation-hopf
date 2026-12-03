import Round2uBatch0620P0
import Round2uBatch0620P1
import Round2uBatch0620P2
import Round2uBatch0620P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0620S0N1536 : Budget r0620Packed 620 r0620Den 0 1536 695 := @join r0620Packed 620 r0620Den 0 768 768 149 546 r0620Part0 r0620Part1
private theorem r0620S1536N1172 : Budget r0620Packed 620 r0620Den 1536 1172 598 := @join r0620Packed 620 r0620Den 1536 768 404 573 25 r0620Part2 r0620Part3
private theorem r0620S0N2708 : Budget r0620Packed 620 r0620Den 0 2708 1293 := @join r0620Packed 620 r0620Den 0 1536 1172 695 598 r0620S0N1536 r0620S1536N1172
theorem r0620 : (∑ j : Row, |coeff 620 j|) ≤ 8/10^11 :=
  close_row 620 (p:=r0620Packed) (d:=r0620Den) (b:=1293) r0620Bits r0620Scale (by decide) r0620S0N2708
#print axioms r0620
end HopfSpec.MixedReport.FrozenRows.RowBatch
