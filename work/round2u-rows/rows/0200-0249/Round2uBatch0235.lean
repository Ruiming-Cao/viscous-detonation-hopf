import Round2uBatch0235P0
import Round2uBatch0235P1
import Round2uBatch0235P2
import Round2uBatch0235P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0235S0N1536 : Budget r0235Packed 235 r0235Den 0 1536 1351 := @join r0235Packed 235 r0235Den 0 768 768 566 785 r0235Part0 r0235Part1
private theorem r0235S1536N1172 : Budget r0235Packed 235 r0235Den 1536 1172 802 := @join r0235Packed 235 r0235Den 1536 768 404 777 25 r0235Part2 r0235Part3
private theorem r0235S0N2708 : Budget r0235Packed 235 r0235Den 0 2708 2153 := @join r0235Packed 235 r0235Den 0 1536 1172 1351 802 r0235S0N1536 r0235S1536N1172
theorem r0235 : (∑ j : Row, |coeff 235 j|) ≤ 8/10^11 :=
  close_row 235 (p:=r0235Packed) (d:=r0235Den) (b:=2153) r0235Bits r0235Scale (by decide) r0235S0N2708
#print axioms r0235
end HopfSpec.MixedReport.FrozenRows.RowBatch
