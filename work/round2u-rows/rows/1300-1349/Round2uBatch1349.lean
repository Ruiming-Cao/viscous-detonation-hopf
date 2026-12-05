import Round2uBatch1349P0
import Round2uBatch1349P1
import Round2uBatch1349P2
import Round2uBatch1349P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1349S0N1536 : Budget r1349Packed 1349 r1349Den 0 1536 475 := @join r1349Packed 1349 r1349Den 0 768 768 48 427 r1349Part0 r1349Part1
private theorem r1349S1536N1172 : Budget r1349Packed 1349 r1349Den 1536 1172 1468 := @join r1349Packed 1349 r1349Den 1536 768 404 1443 25 r1349Part2 r1349Part3
private theorem r1349S0N2708 : Budget r1349Packed 1349 r1349Den 0 2708 1943 := @join r1349Packed 1349 r1349Den 0 1536 1172 475 1468 r1349S0N1536 r1349S1536N1172
theorem r1349 : (∑ j : Row, |coeff 1349 j|) ≤ 8/10^11 :=
  close_row 1349 (p:=r1349Packed) (d:=r1349Den) (b:=1943) r1349Bits r1349Scale (by decide) r1349S0N2708
#print axioms r1349
end HopfSpec.MixedReport.FrozenRows.RowBatch
