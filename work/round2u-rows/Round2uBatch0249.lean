import Round2uBatch0249P0
import Round2uBatch0249P1
import Round2uBatch0249P2
import Round2uBatch0249P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0249S0N1536 : Budget r0249Packed 249 r0249Den 0 1536 2197 := @join r0249Packed 249 r0249Den 0 768 768 882 1315 r0249Part0 r0249Part1
private theorem r0249S1536N1172 : Budget r0249Packed 249 r0249Den 1536 1172 1346 := @join r0249Packed 249 r0249Den 1536 768 404 1321 25 r0249Part2 r0249Part3
private theorem r0249S0N2708 : Budget r0249Packed 249 r0249Den 0 2708 3543 := @join r0249Packed 249 r0249Den 0 1536 1172 2197 1346 r0249S0N1536 r0249S1536N1172
theorem r0249 : (∑ j : Row, |coeff 249 j|) ≤ 8/10^11 :=
  close_row 249 (p:=r0249Packed) (d:=r0249Den) (b:=3543) r0249Bits r0249Scale (by decide) r0249S0N2708
#print axioms r0249
end HopfSpec.MixedReport.FrozenRows.RowBatch
