import Round2uBatch0231P0
import Round2uBatch0231P1
import Round2uBatch0231P2
import Round2uBatch0231P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0231S0N1536 : Budget r0231Packed 231 r0231Den 0 1536 1304 := @join r0231Packed 231 r0231Den 0 768 768 571 733 r0231Part0 r0231Part1
private theorem r0231S1536N1172 : Budget r0231Packed 231 r0231Den 1536 1172 727 := @join r0231Packed 231 r0231Den 1536 768 404 702 25 r0231Part2 r0231Part3
private theorem r0231S0N2708 : Budget r0231Packed 231 r0231Den 0 2708 2031 := @join r0231Packed 231 r0231Den 0 1536 1172 1304 727 r0231S0N1536 r0231S1536N1172
theorem r0231 : (∑ j : Row, |coeff 231 j|) ≤ 8/10^11 :=
  close_row 231 (p:=r0231Packed) (d:=r0231Den) (b:=2031) r0231Bits r0231Scale (by decide) r0231S0N2708
#print axioms r0231
end HopfSpec.MixedReport.FrozenRows.RowBatch
