import Round2uBatch1668P0
import Round2uBatch1668P1
import Round2uBatch1668P2
import Round2uBatch1668P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1668S0N1536 : Budget r1668Packed 1668 r1668Den 0 1536 96 := @join r1668Packed 1668 r1668Den 0 768 768 48 48 r1668Part0 r1668Part1
private theorem r1668S1536N1172 : Budget r1668Packed 1668 r1668Den 1536 1172 481 := @join r1668Packed 1668 r1668Den 1536 768 404 456 25 r1668Part2 r1668Part3
private theorem r1668S0N2708 : Budget r1668Packed 1668 r1668Den 0 2708 577 := @join r1668Packed 1668 r1668Den 0 1536 1172 96 481 r1668S0N1536 r1668S1536N1172
theorem r1668 : (∑ j : Row, |coeff 1668 j|) ≤ 8/10^11 :=
  close_row 1668 (p:=r1668Packed) (d:=r1668Den) (b:=577) r1668Bits r1668Scale (by decide) r1668S0N2708
#print axioms r1668
end HopfSpec.MixedReport.FrozenRows.RowBatch
