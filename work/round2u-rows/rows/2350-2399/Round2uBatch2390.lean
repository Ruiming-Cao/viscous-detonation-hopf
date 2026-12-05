import Round2uBatch2390P0
import Round2uBatch2390P1
import Round2uBatch2390P2
import Round2uBatch2390P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2390S0N1536 : Budget r2390Packed 2390 r2390Den 0 1536 96 := @join r2390Packed 2390 r2390Den 0 768 768 48 48 r2390Part0 r2390Part1
private theorem r2390S1536N1172 : Budget r2390Packed 2390 r2390Den 1536 1172 1486 := @join r2390Packed 2390 r2390Den 1536 768 404 48 1438 r2390Part2 r2390Part3
private theorem r2390S0N2708 : Budget r2390Packed 2390 r2390Den 0 2708 1582 := @join r2390Packed 2390 r2390Den 0 1536 1172 96 1486 r2390S0N1536 r2390S1536N1172
theorem r2390 : (∑ j : Row, |coeff 2390 j|) ≤ 8/10^11 :=
  close_row 2390 (p:=r2390Packed) (d:=r2390Den) (b:=1582) r2390Bits r2390Scale (by decide) r2390S0N2708
#print axioms r2390
end HopfSpec.MixedReport.FrozenRows.RowBatch
