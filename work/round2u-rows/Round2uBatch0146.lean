import Round2uBatch0146P0
import Round2uBatch0146P1
import Round2uBatch0146P2
import Round2uBatch0146P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0146S0N1536 : Budget r0146Packed 146 r0146Den 0 1536 4134 := @join r0146Packed 146 r0146Den 0 768 768 1900 2234 r0146Part0 r0146Part1
private theorem r0146S1536N1172 : Budget r0146Packed 146 r0146Den 1536 1172 2274 := @join r0146Packed 146 r0146Den 1536 768 404 2249 25 r0146Part2 r0146Part3
private theorem r0146S0N2708 : Budget r0146Packed 146 r0146Den 0 2708 6408 := @join r0146Packed 146 r0146Den 0 1536 1172 4134 2274 r0146S0N1536 r0146S1536N1172
theorem r0146 : (∑ j : Row, |coeff 146 j|) ≤ 8/10^11 :=
  close_row 146 (p:=r0146Packed) (d:=r0146Den) (b:=6408) r0146Bits r0146Scale (by decide) r0146S0N2708
#print axioms r0146
end HopfSpec.MixedReport.FrozenRows.RowBatch
