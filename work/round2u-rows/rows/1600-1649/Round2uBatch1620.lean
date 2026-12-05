import Round2uBatch1620P0
import Round2uBatch1620P1
import Round2uBatch1620P2
import Round2uBatch1620P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1620S0N1536 : Budget r1620Packed 1620 r1620Den 0 1536 96 := @join r1620Packed 1620 r1620Den 0 768 768 48 48 r1620Part0 r1620Part1
private theorem r1620S1536N1172 : Budget r1620Packed 1620 r1620Den 1536 1172 538 := @join r1620Packed 1620 r1620Den 1536 768 404 513 25 r1620Part2 r1620Part3
private theorem r1620S0N2708 : Budget r1620Packed 1620 r1620Den 0 2708 634 := @join r1620Packed 1620 r1620Den 0 1536 1172 96 538 r1620S0N1536 r1620S1536N1172
theorem r1620 : (∑ j : Row, |coeff 1620 j|) ≤ 8/10^11 :=
  close_row 1620 (p:=r1620Packed) (d:=r1620Den) (b:=634) r1620Bits r1620Scale (by decide) r1620S0N2708
#print axioms r1620
end HopfSpec.MixedReport.FrozenRows.RowBatch
