import Round2uBatch0987P0
import Round2uBatch0987P1
import Round2uBatch0987P2
import Round2uBatch0987P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0987S0N1536 : Budget r0987Packed 987 r0987Den 0 1536 691 := @join r0987Packed 987 r0987Den 0 768 768 48 643 r0987Part0 r0987Part1
private theorem r0987S1536N1172 : Budget r0987Packed 987 r0987Den 1536 1172 813 := @join r0987Packed 987 r0987Den 1536 768 404 788 25 r0987Part2 r0987Part3
private theorem r0987S0N2708 : Budget r0987Packed 987 r0987Den 0 2708 1504 := @join r0987Packed 987 r0987Den 0 1536 1172 691 813 r0987S0N1536 r0987S1536N1172
theorem r0987 : (∑ j : Row, |coeff 987 j|) ≤ 8/10^11 :=
  close_row 987 (p:=r0987Packed) (d:=r0987Den) (b:=1504) r0987Bits r0987Scale (by decide) r0987S0N2708
#print axioms r0987
end HopfSpec.MixedReport.FrozenRows.RowBatch
