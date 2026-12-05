import Round2uBatch0878P0
import Round2uBatch0878P1
import Round2uBatch0878P2
import Round2uBatch0878P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0878S0N1536 : Budget r0878Packed 878 r0878Den 0 1536 2038 := @join r0878Packed 878 r0878Den 0 768 768 48 1990 r0878Part0 r0878Part1
private theorem r0878S1536N1172 : Budget r0878Packed 878 r0878Den 1536 1172 2267 := @join r0878Packed 878 r0878Den 1536 768 404 2242 25 r0878Part2 r0878Part3
private theorem r0878S0N2708 : Budget r0878Packed 878 r0878Den 0 2708 4305 := @join r0878Packed 878 r0878Den 0 1536 1172 2038 2267 r0878S0N1536 r0878S1536N1172
theorem r0878 : (∑ j : Row, |coeff 878 j|) ≤ 8/10^11 :=
  close_row 878 (p:=r0878Packed) (d:=r0878Den) (b:=4305) r0878Bits r0878Scale (by decide) r0878S0N2708
#print axioms r0878
end HopfSpec.MixedReport.FrozenRows.RowBatch
