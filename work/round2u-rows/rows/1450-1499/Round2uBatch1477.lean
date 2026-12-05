import Round2uBatch1477P0
import Round2uBatch1477P1
import Round2uBatch1477P2
import Round2uBatch1477P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1477S0N1536 : Budget r1477Packed 1477 r1477Den 0 1536 236 := @join r1477Packed 1477 r1477Den 0 768 768 48 188 r1477Part0 r1477Part1
private theorem r1477S1536N1172 : Budget r1477Packed 1477 r1477Den 1536 1172 1290 := @join r1477Packed 1477 r1477Den 1536 768 404 1265 25 r1477Part2 r1477Part3
private theorem r1477S0N2708 : Budget r1477Packed 1477 r1477Den 0 2708 1526 := @join r1477Packed 1477 r1477Den 0 1536 1172 236 1290 r1477S0N1536 r1477S1536N1172
theorem r1477 : (∑ j : Row, |coeff 1477 j|) ≤ 8/10^11 :=
  close_row 1477 (p:=r1477Packed) (d:=r1477Den) (b:=1526) r1477Bits r1477Scale (by decide) r1477S0N2708
#print axioms r1477
end HopfSpec.MixedReport.FrozenRows.RowBatch
