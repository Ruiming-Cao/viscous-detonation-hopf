import Round2uBatch2573P0
import Round2uBatch2573P1
import Round2uBatch2573P2
import Round2uBatch2573P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2573S0N1536 : Budget r2573Packed 2573 r2573Den 0 1536 96 := @join r2573Packed 2573 r2573Den 0 768 768 48 48 r2573Part0 r2573Part1
private theorem r2573S1536N1172 : Budget r2573Packed 2573 r2573Den 1536 1172 2435 := @join r2573Packed 2573 r2573Den 1536 768 404 48 2387 r2573Part2 r2573Part3
private theorem r2573S0N2708 : Budget r2573Packed 2573 r2573Den 0 2708 2531 := @join r2573Packed 2573 r2573Den 0 1536 1172 96 2435 r2573S0N1536 r2573S1536N1172
theorem r2573 : (∑ j : Row, |coeff 2573 j|) ≤ 8/10^11 :=
  close_row 2573 (p:=r2573Packed) (d:=r2573Den) (b:=2531) r2573Bits r2573Scale (by decide) r2573S0N2708
#print axioms r2573
end HopfSpec.MixedReport.FrozenRows.RowBatch
