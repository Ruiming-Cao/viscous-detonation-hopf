import Round2uBatch0862P0
import Round2uBatch0862P1
import Round2uBatch0862P2
import Round2uBatch0862P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0862S0N1536 : Budget r0862Packed 862 r0862Den 0 1536 2098 := @join r0862Packed 862 r0862Den 0 768 768 48 2050 r0862Part0 r0862Part1
private theorem r0862S1536N1172 : Budget r0862Packed 862 r0862Den 1536 1172 2349 := @join r0862Packed 862 r0862Den 1536 768 404 2323 26 r0862Part2 r0862Part3
private theorem r0862S0N2708 : Budget r0862Packed 862 r0862Den 0 2708 4447 := @join r0862Packed 862 r0862Den 0 1536 1172 2098 2349 r0862S0N1536 r0862S1536N1172
theorem r0862 : (∑ j : Row, |coeff 862 j|) ≤ 8/10^11 :=
  close_row 862 (p:=r0862Packed) (d:=r0862Den) (b:=4447) r0862Bits r0862Scale (by decide) r0862S0N2708
#print axioms r0862
end HopfSpec.MixedReport.FrozenRows.RowBatch
