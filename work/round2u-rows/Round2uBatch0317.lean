import Round2uBatch0317P0
import Round2uBatch0317P1
import Round2uBatch0317P2
import Round2uBatch0317P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0317S0N1536 : Budget r0317Packed 317 r0317Den 0 1536 2097 := @join r0317Packed 317 r0317Den 0 768 768 775 1322 r0317Part0 r0317Part1
private theorem r0317S1536N1172 : Budget r0317Packed 317 r0317Den 1536 1172 1383 := @join r0317Packed 317 r0317Den 1536 768 404 1358 25 r0317Part2 r0317Part3
private theorem r0317S0N2708 : Budget r0317Packed 317 r0317Den 0 2708 3480 := @join r0317Packed 317 r0317Den 0 1536 1172 2097 1383 r0317S0N1536 r0317S1536N1172
theorem r0317 : (∑ j : Row, |coeff 317 j|) ≤ 8/10^11 :=
  close_row 317 (p:=r0317Packed) (d:=r0317Den) (b:=3480) r0317Bits r0317Scale (by decide) r0317S0N2708
#print axioms r0317
end HopfSpec.MixedReport.FrozenRows.RowBatch
