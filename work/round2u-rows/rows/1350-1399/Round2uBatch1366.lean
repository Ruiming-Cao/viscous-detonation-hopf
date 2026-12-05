import Round2uBatch1366P0
import Round2uBatch1366P1
import Round2uBatch1366P2
import Round2uBatch1366P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1366S0N1536 : Budget r1366Packed 1366 r1366Den 0 1536 698 := @join r1366Packed 1366 r1366Den 0 768 768 48 650 r1366Part0 r1366Part1
private theorem r1366S1536N1172 : Budget r1366Packed 1366 r1366Den 1536 1172 2481 := @join r1366Packed 1366 r1366Den 1536 768 404 2456 25 r1366Part2 r1366Part3
private theorem r1366S0N2708 : Budget r1366Packed 1366 r1366Den 0 2708 3179 := @join r1366Packed 1366 r1366Den 0 1536 1172 698 2481 r1366S0N1536 r1366S1536N1172
theorem r1366 : (∑ j : Row, |coeff 1366 j|) ≤ 8/10^11 :=
  close_row 1366 (p:=r1366Packed) (d:=r1366Den) (b:=3179) r1366Bits r1366Scale (by decide) r1366S0N2708
#print axioms r1366
end HopfSpec.MixedReport.FrozenRows.RowBatch
