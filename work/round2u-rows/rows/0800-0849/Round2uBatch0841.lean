import Round2uBatch0841P0
import Round2uBatch0841P1
import Round2uBatch0841P2
import Round2uBatch0841P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0841S0N1536 : Budget r0841Packed 841 r0841Den 0 1536 1260 := @join r0841Packed 841 r0841Den 0 768 768 48 1212 r0841Part0 r0841Part1
private theorem r0841S1536N1172 : Budget r0841Packed 841 r0841Den 1536 1172 1414 := @join r0841Packed 841 r0841Den 1536 768 404 1389 25 r0841Part2 r0841Part3
private theorem r0841S0N2708 : Budget r0841Packed 841 r0841Den 0 2708 2674 := @join r0841Packed 841 r0841Den 0 1536 1172 1260 1414 r0841S0N1536 r0841S1536N1172
theorem r0841 : (∑ j : Row, |coeff 841 j|) ≤ 8/10^11 :=
  close_row 841 (p:=r0841Packed) (d:=r0841Den) (b:=2674) r0841Bits r0841Scale (by decide) r0841S0N2708
#print axioms r0841
end HopfSpec.MixedReport.FrozenRows.RowBatch
