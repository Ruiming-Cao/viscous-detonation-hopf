import Round2uBatch2472P0
import Round2uBatch2472P1
import Round2uBatch2472P2
import Round2uBatch2472P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2472S0N1536 : Budget r2472Packed 2472 r2472Den 0 1536 96 := @join r2472Packed 2472 r2472Den 0 768 768 48 48 r2472Part0 r2472Part1
private theorem r2472S1536N1172 : Budget r2472Packed 2472 r2472Den 1536 1172 1243 := @join r2472Packed 2472 r2472Den 1536 768 404 48 1195 r2472Part2 r2472Part3
private theorem r2472S0N2708 : Budget r2472Packed 2472 r2472Den 0 2708 1339 := @join r2472Packed 2472 r2472Den 0 1536 1172 96 1243 r2472S0N1536 r2472S1536N1172
theorem r2472 : (∑ j : Row, |coeff 2472 j|) ≤ 8/10^11 :=
  close_row 2472 (p:=r2472Packed) (d:=r2472Den) (b:=1339) r2472Bits r2472Scale (by decide) r2472S0N2708
#print axioms r2472
end HopfSpec.MixedReport.FrozenRows.RowBatch
