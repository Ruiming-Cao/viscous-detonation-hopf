import Round2uBatch0858P0
import Round2uBatch0858P1
import Round2uBatch0858P2
import Round2uBatch0858P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0858S0N1536 : Budget r0858Packed 858 r0858Den 0 1536 2030 := @join r0858Packed 858 r0858Den 0 768 768 48 1982 r0858Part0 r0858Part1
private theorem r0858S1536N1172 : Budget r0858Packed 858 r0858Den 1536 1172 2432 := @join r0858Packed 858 r0858Den 1536 768 404 2407 25 r0858Part2 r0858Part3
private theorem r0858S0N2708 : Budget r0858Packed 858 r0858Den 0 2708 4462 := @join r0858Packed 858 r0858Den 0 1536 1172 2030 2432 r0858S0N1536 r0858S1536N1172
theorem r0858 : (∑ j : Row, |coeff 858 j|) ≤ 8/10^11 :=
  close_row 858 (p:=r0858Packed) (d:=r0858Den) (b:=4462) r0858Bits r0858Scale (by decide) r0858S0N2708
#print axioms r0858
end HopfSpec.MixedReport.FrozenRows.RowBatch
