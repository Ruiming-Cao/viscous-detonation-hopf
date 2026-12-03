import Round2uBatch0430P0
import Round2uBatch0430P1
import Round2uBatch0430P2
import Round2uBatch0430P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0430S0N1536 : Budget r0430Packed 430 r0430Den 0 1536 3500 := @join r0430Packed 430 r0430Den 0 768 768 1069 2431 r0430Part0 r0430Part1
private theorem r0430S1536N1172 : Budget r0430Packed 430 r0430Den 1536 1172 2319 := @join r0430Packed 430 r0430Den 1536 768 404 2293 26 r0430Part2 r0430Part3
private theorem r0430S0N2708 : Budget r0430Packed 430 r0430Den 0 2708 5819 := @join r0430Packed 430 r0430Den 0 1536 1172 3500 2319 r0430S0N1536 r0430S1536N1172
theorem r0430 : (∑ j : Row, |coeff 430 j|) ≤ 8/10^11 :=
  close_row 430 (p:=r0430Packed) (d:=r0430Den) (b:=5819) r0430Bits r0430Scale (by decide) r0430S0N2708
#print axioms r0430
end HopfSpec.MixedReport.FrozenRows.RowBatch
