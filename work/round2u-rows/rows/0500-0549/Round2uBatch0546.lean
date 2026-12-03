import Round2uBatch0546P0
import Round2uBatch0546P1
import Round2uBatch0546P2
import Round2uBatch0546P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0546S0N1536 : Budget r0546Packed 546 r0546Den 0 1536 3105 := @join r0546Packed 546 r0546Den 0 768 768 709 2396 r0546Part0 r0546Part1
private theorem r0546S1536N1172 : Budget r0546Packed 546 r0546Den 1536 1172 2398 := @join r0546Packed 546 r0546Den 1536 768 404 2373 25 r0546Part2 r0546Part3
private theorem r0546S0N2708 : Budget r0546Packed 546 r0546Den 0 2708 5503 := @join r0546Packed 546 r0546Den 0 1536 1172 3105 2398 r0546S0N1536 r0546S1536N1172
theorem r0546 : (∑ j : Row, |coeff 546 j|) ≤ 8/10^11 :=
  close_row 546 (p:=r0546Packed) (d:=r0546Den) (b:=5503) r0546Bits r0546Scale (by decide) r0546S0N2708
#print axioms r0546
end HopfSpec.MixedReport.FrozenRows.RowBatch
