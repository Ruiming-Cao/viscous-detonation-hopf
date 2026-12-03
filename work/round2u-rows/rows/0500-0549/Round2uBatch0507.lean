import Round2uBatch0507P0
import Round2uBatch0507P1
import Round2uBatch0507P2
import Round2uBatch0507P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0507S0N1536 : Budget r0507Packed 507 r0507Den 0 1536 1088 := @join r0507Packed 507 r0507Den 0 768 768 320 768 r0507Part0 r0507Part1
private theorem r0507S1536N1172 : Budget r0507Packed 507 r0507Den 1536 1172 818 := @join r0507Packed 507 r0507Den 1536 768 404 793 25 r0507Part2 r0507Part3
private theorem r0507S0N2708 : Budget r0507Packed 507 r0507Den 0 2708 1906 := @join r0507Packed 507 r0507Den 0 1536 1172 1088 818 r0507S0N1536 r0507S1536N1172
theorem r0507 : (∑ j : Row, |coeff 507 j|) ≤ 8/10^11 :=
  close_row 507 (p:=r0507Packed) (d:=r0507Den) (b:=1906) r0507Bits r0507Scale (by decide) r0507S0N2708
#print axioms r0507
end HopfSpec.MixedReport.FrozenRows.RowBatch
