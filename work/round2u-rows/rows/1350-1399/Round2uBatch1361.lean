import Round2uBatch1361P0
import Round2uBatch1361P1
import Round2uBatch1361P2
import Round2uBatch1361P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1361S0N1536 : Budget r1361Packed 1361 r1361Den 0 1536 422 := @join r1361Packed 1361 r1361Den 0 768 768 48 374 r1361Part0 r1361Part1
private theorem r1361S1536N1172 : Budget r1361Packed 1361 r1361Den 1536 1172 1467 := @join r1361Packed 1361 r1361Den 1536 768 404 1442 25 r1361Part2 r1361Part3
private theorem r1361S0N2708 : Budget r1361Packed 1361 r1361Den 0 2708 1889 := @join r1361Packed 1361 r1361Den 0 1536 1172 422 1467 r1361S0N1536 r1361S1536N1172
theorem r1361 : (∑ j : Row, |coeff 1361 j|) ≤ 8/10^11 :=
  close_row 1361 (p:=r1361Packed) (d:=r1361Den) (b:=1889) r1361Bits r1361Scale (by decide) r1361S0N2708
#print axioms r1361
end HopfSpec.MixedReport.FrozenRows.RowBatch
