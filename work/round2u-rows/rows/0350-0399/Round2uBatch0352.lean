import Round2uBatch0352P0
import Round2uBatch0352P1
import Round2uBatch0352P2
import Round2uBatch0352P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0352S0N1536 : Budget r0352Packed 352 r0352Den 0 1536 887 := @join r0352Packed 352 r0352Den 0 768 768 319 568 r0352Part0 r0352Part1
private theorem r0352S1536N1172 : Budget r0352Packed 352 r0352Den 1536 1172 600 := @join r0352Packed 352 r0352Den 1536 768 404 575 25 r0352Part2 r0352Part3
private theorem r0352S0N2708 : Budget r0352Packed 352 r0352Den 0 2708 1487 := @join r0352Packed 352 r0352Den 0 1536 1172 887 600 r0352S0N1536 r0352S1536N1172
theorem r0352 : (∑ j : Row, |coeff 352 j|) ≤ 8/10^11 :=
  close_row 352 (p:=r0352Packed) (d:=r0352Den) (b:=1487) r0352Bits r0352Scale (by decide) r0352S0N2708
#print axioms r0352
end HopfSpec.MixedReport.FrozenRows.RowBatch
