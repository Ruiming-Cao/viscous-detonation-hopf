import Round2uBatch0178P0
import Round2uBatch0178P1
import Round2uBatch0178P2
import Round2uBatch0178P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0178S0N1536 : Budget r0178Packed 178 r0178Den 0 1536 4143 := @join r0178Packed 178 r0178Den 0 768 768 1832 2311 r0178Part0 r0178Part1
private theorem r0178S1536N1172 : Budget r0178Packed 178 r0178Den 1536 1172 2369 := @join r0178Packed 178 r0178Den 1536 768 404 2344 25 r0178Part2 r0178Part3
private theorem r0178S0N2708 : Budget r0178Packed 178 r0178Den 0 2708 6512 := @join r0178Packed 178 r0178Den 0 1536 1172 4143 2369 r0178S0N1536 r0178S1536N1172
theorem r0178 : (∑ j : Row, |coeff 178 j|) ≤ 8/10^11 :=
  close_row 178 (p:=r0178Packed) (d:=r0178Den) (b:=6512) r0178Bits r0178Scale (by decide) r0178S0N2708
#print axioms r0178
end HopfSpec.MixedReport.FrozenRows.RowBatch
