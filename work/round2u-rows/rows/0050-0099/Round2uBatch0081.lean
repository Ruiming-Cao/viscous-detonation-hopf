import Round2uBatch0081P0
import Round2uBatch0081P1
import Round2uBatch0081P2
import Round2uBatch0081P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0081S0N1536 : Budget r0081Packed 81 r0081Den 0 1536 2477 := @join r0081Packed 81 r0081Den 0 768 768 1144 1333 r0081Part0 r0081Part1
private theorem r0081S1536N1172 : Budget r0081Packed 81 r0081Den 1536 1172 1383 := @join r0081Packed 81 r0081Den 1536 768 404 1358 25 r0081Part2 r0081Part3
private theorem r0081S0N2708 : Budget r0081Packed 81 r0081Den 0 2708 3860 := @join r0081Packed 81 r0081Den 0 1536 1172 2477 1383 r0081S0N1536 r0081S1536N1172
theorem r0081 : (∑ j : Row, |coeff 81 j|) ≤ 8/10^11 :=
  close_row 81 (p:=r0081Packed) (d:=r0081Den) (b:=3860) r0081Bits r0081Scale (by decide) r0081S0N2708
#print axioms r0081
end HopfSpec.MixedReport.FrozenRows.RowBatch
