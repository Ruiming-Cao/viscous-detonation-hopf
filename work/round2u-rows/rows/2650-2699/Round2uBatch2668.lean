import Round2uBatch2668P0
import Round2uBatch2668P1
import Round2uBatch2668P2
import Round2uBatch2668P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2668S0N1536 : Budget r2668Packed 2668 r2668Den 0 1536 96 := @join r2668Packed 2668 r2668Den 0 768 768 48 48 r2668Part0 r2668Part1
private theorem r2668S1536N1172 : Budget r2668Packed 2668 r2668Den 1536 1172 351 := @join r2668Packed 2668 r2668Den 1536 768 404 48 303 r2668Part2 r2668Part3
private theorem r2668S0N2708 : Budget r2668Packed 2668 r2668Den 0 2708 447 := @join r2668Packed 2668 r2668Den 0 1536 1172 96 351 r2668S0N1536 r2668S1536N1172
theorem r2668 : (∑ j : Row, |coeff 2668 j|) ≤ 8/10^11 :=
  close_row 2668 (p:=r2668Packed) (d:=r2668Den) (b:=447) r2668Bits r2668Scale (by decide) r2668S0N2708
#print axioms r2668
end HopfSpec.MixedReport.FrozenRows.RowBatch
