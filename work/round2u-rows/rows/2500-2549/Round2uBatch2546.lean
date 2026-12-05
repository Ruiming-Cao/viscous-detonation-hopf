import Round2uBatch2546P0
import Round2uBatch2546P1
import Round2uBatch2546P2
import Round2uBatch2546P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2546S0N1536 : Budget r2546Packed 2546 r2546Den 0 1536 96 := @join r2546Packed 2546 r2546Den 0 768 768 48 48 r2546Part0 r2546Part1
private theorem r2546S1536N1172 : Budget r2546Packed 2546 r2546Den 1536 1172 5860 := @join r2546Packed 2546 r2546Den 1536 768 404 48 5812 r2546Part2 r2546Part3
private theorem r2546S0N2708 : Budget r2546Packed 2546 r2546Den 0 2708 5956 := @join r2546Packed 2546 r2546Den 0 1536 1172 96 5860 r2546S0N1536 r2546S1536N1172
theorem r2546 : (∑ j : Row, |coeff 2546 j|) ≤ 8/10^11 :=
  close_row 2546 (p:=r2546Packed) (d:=r2546Den) (b:=5956) r2546Bits r2546Scale (by decide) r2546S0N2708
#print axioms r2546
end HopfSpec.MixedReport.FrozenRows.RowBatch
