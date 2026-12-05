import Round2uBatch1561P0
import Round2uBatch1561P1
import Round2uBatch1561P2
import Round2uBatch1561P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1561S0N1536 : Budget r1561Packed 1561 r1561Den 0 1536 96 := @join r1561Packed 1561 r1561Den 0 768 768 48 48 r1561Part0 r1561Part1
private theorem r1561S1536N1172 : Budget r1561Packed 1561 r1561Den 1536 1172 1297 := @join r1561Packed 1561 r1561Den 1536 768 404 1272 25 r1561Part2 r1561Part3
private theorem r1561S0N2708 : Budget r1561Packed 1561 r1561Den 0 2708 1393 := @join r1561Packed 1561 r1561Den 0 1536 1172 96 1297 r1561S0N1536 r1561S1536N1172
theorem r1561 : (∑ j : Row, |coeff 1561 j|) ≤ 8/10^11 :=
  close_row 1561 (p:=r1561Packed) (d:=r1561Den) (b:=1393) r1561Bits r1561Scale (by decide) r1561S0N2708
#print axioms r1561
end HopfSpec.MixedReport.FrozenRows.RowBatch
