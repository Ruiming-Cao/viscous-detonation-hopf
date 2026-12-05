import Round2uBatch2290P0
import Round2uBatch2290P1
import Round2uBatch2290P2
import Round2uBatch2290P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2290S0N1536 : Budget r2290Packed 2290 r2290Den 0 1536 96 := @join r2290Packed 2290 r2290Den 0 768 768 48 48 r2290Part0 r2290Part1
private theorem r2290S1536N1172 : Budget r2290Packed 2290 r2290Den 1536 1172 345 := @join r2290Packed 2290 r2290Den 1536 768 404 129 216 r2290Part2 r2290Part3
private theorem r2290S0N2708 : Budget r2290Packed 2290 r2290Den 0 2708 441 := @join r2290Packed 2290 r2290Den 0 1536 1172 96 345 r2290S0N1536 r2290S1536N1172
theorem r2290 : (∑ j : Row, |coeff 2290 j|) ≤ 8/10^11 :=
  close_row 2290 (p:=r2290Packed) (d:=r2290Den) (b:=441) r2290Bits r2290Scale (by decide) r2290S0N2708
#print axioms r2290
end HopfSpec.MixedReport.FrozenRows.RowBatch
