import Round2uBatch1389P0
import Round2uBatch1389P1
import Round2uBatch1389P2
import Round2uBatch1389P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1389S0N1536 : Budget r1389Packed 1389 r1389Den 0 1536 403 := @join r1389Packed 1389 r1389Den 0 768 768 48 355 r1389Part0 r1389Part1
private theorem r1389S1536N1172 : Budget r1389Packed 1389 r1389Den 1536 1172 1405 := @join r1389Packed 1389 r1389Den 1536 768 404 1380 25 r1389Part2 r1389Part3
private theorem r1389S0N2708 : Budget r1389Packed 1389 r1389Den 0 2708 1808 := @join r1389Packed 1389 r1389Den 0 1536 1172 403 1405 r1389S0N1536 r1389S1536N1172
theorem r1389 : (∑ j : Row, |coeff 1389 j|) ≤ 8/10^11 :=
  close_row 1389 (p:=r1389Packed) (d:=r1389Den) (b:=1808) r1389Bits r1389Scale (by decide) r1389S0N2708
#print axioms r1389
end HopfSpec.MixedReport.FrozenRows.RowBatch
