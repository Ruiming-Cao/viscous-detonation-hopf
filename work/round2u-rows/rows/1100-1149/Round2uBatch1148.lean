import Round2uBatch1148P0
import Round2uBatch1148P1
import Round2uBatch1148P2
import Round2uBatch1148P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1148S0N1536 : Budget r1148Packed 1148 r1148Den 0 1536 408 := @join r1148Packed 1148 r1148Den 0 768 768 48 360 r1148Part0 r1148Part1
private theorem r1148S1536N1172 : Budget r1148Packed 1148 r1148Den 1536 1172 607 := @join r1148Packed 1148 r1148Den 1536 768 404 582 25 r1148Part2 r1148Part3
private theorem r1148S0N2708 : Budget r1148Packed 1148 r1148Den 0 2708 1015 := @join r1148Packed 1148 r1148Den 0 1536 1172 408 607 r1148S0N1536 r1148S1536N1172
theorem r1148 : (∑ j : Row, |coeff 1148 j|) ≤ 8/10^11 :=
  close_row 1148 (p:=r1148Packed) (d:=r1148Den) (b:=1015) r1148Bits r1148Scale (by decide) r1148S0N2708
#print axioms r1148
end HopfSpec.MixedReport.FrozenRows.RowBatch
