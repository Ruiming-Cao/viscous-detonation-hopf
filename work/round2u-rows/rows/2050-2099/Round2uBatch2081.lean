import Round2uBatch2081P0
import Round2uBatch2081P1
import Round2uBatch2081P2
import Round2uBatch2081P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2081S0N1536 : Budget r2081Packed 2081 r2081Den 0 1536 96 := @join r2081Packed 2081 r2081Den 0 768 768 48 48 r2081Part0 r2081Part1
private theorem r2081S1536N1172 : Budget r2081Packed 2081 r2081Den 1536 1172 326 := @join r2081Packed 2081 r2081Den 1536 768 404 301 25 r2081Part2 r2081Part3
private theorem r2081S0N2708 : Budget r2081Packed 2081 r2081Den 0 2708 422 := @join r2081Packed 2081 r2081Den 0 1536 1172 96 326 r2081S0N1536 r2081S1536N1172
theorem r2081 : (∑ j : Row, |coeff 2081 j|) ≤ 8/10^11 :=
  close_row 2081 (p:=r2081Packed) (d:=r2081Den) (b:=422) r2081Bits r2081Scale (by decide) r2081S0N2708
#print axioms r2081
end HopfSpec.MixedReport.FrozenRows.RowBatch
