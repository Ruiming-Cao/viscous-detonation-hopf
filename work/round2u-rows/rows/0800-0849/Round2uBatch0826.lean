import Round2uBatch0826P0
import Round2uBatch0826P1
import Round2uBatch0826P2
import Round2uBatch0826P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0826S0N1536 : Budget r0826Packed 826 r0826Den 0 1536 2327 := @join r0826Packed 826 r0826Den 0 768 768 48 2279 r0826Part0 r0826Part1
private theorem r0826S1536N1172 : Budget r0826Packed 826 r0826Den 1536 1172 2368 := @join r0826Packed 826 r0826Den 1536 768 404 2342 26 r0826Part2 r0826Part3
private theorem r0826S0N2708 : Budget r0826Packed 826 r0826Den 0 2708 4695 := @join r0826Packed 826 r0826Den 0 1536 1172 2327 2368 r0826S0N1536 r0826S1536N1172
theorem r0826 : (∑ j : Row, |coeff 826 j|) ≤ 8/10^11 :=
  close_row 826 (p:=r0826Packed) (d:=r0826Den) (b:=4695) r0826Bits r0826Scale (by decide) r0826S0N2708
#print axioms r0826
end HopfSpec.MixedReport.FrozenRows.RowBatch
