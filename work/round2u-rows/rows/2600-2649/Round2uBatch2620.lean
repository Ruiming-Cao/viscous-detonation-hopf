import Round2uBatch2620P0
import Round2uBatch2620P1
import Round2uBatch2620P2
import Round2uBatch2620P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2620S0N1536 : Budget r2620Packed 2620 r2620Den 0 1536 96 := @join r2620Packed 2620 r2620Den 0 768 768 48 48 r2620Part0 r2620Part1
private theorem r2620S1536N1172 : Budget r2620Packed 2620 r2620Den 1536 1172 501 := @join r2620Packed 2620 r2620Den 1536 768 404 48 453 r2620Part2 r2620Part3
private theorem r2620S0N2708 : Budget r2620Packed 2620 r2620Den 0 2708 597 := @join r2620Packed 2620 r2620Den 0 1536 1172 96 501 r2620S0N1536 r2620S1536N1172
theorem r2620 : (∑ j : Row, |coeff 2620 j|) ≤ 8/10^11 :=
  close_row 2620 (p:=r2620Packed) (d:=r2620Den) (b:=597) r2620Bits r2620Scale (by decide) r2620S0N2708
#print axioms r2620
end HopfSpec.MixedReport.FrozenRows.RowBatch
