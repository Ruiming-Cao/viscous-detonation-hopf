import Round2uBatch2131P0
import Round2uBatch2131P1
import Round2uBatch2131P2
import Round2uBatch2131P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2131S0N1536 : Budget r2131Packed 2131 r2131Den 0 1536 96 := @join r2131Packed 2131 r2131Den 0 768 768 48 48 r2131Part0 r2131Part1
private theorem r2131S1536N1172 : Budget r2131Packed 2131 r2131Den 1536 1172 187 := @join r2131Packed 2131 r2131Den 1536 768 404 162 25 r2131Part2 r2131Part3
private theorem r2131S0N2708 : Budget r2131Packed 2131 r2131Den 0 2708 283 := @join r2131Packed 2131 r2131Den 0 1536 1172 96 187 r2131S0N1536 r2131S1536N1172
theorem r2131 : (∑ j : Row, |coeff 2131 j|) ≤ 8/10^11 :=
  close_row 2131 (p:=r2131Packed) (d:=r2131Den) (b:=283) r2131Bits r2131Scale (by decide) r2131S0N2708
#print axioms r2131
end HopfSpec.MixedReport.FrozenRows.RowBatch
