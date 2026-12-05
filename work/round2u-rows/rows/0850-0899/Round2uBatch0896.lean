import Round2uBatch0896P0
import Round2uBatch0896P1
import Round2uBatch0896P2
import Round2uBatch0896P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0896S0N1536 : Budget r0896Packed 896 r0896Den 0 1536 548 := @join r0896Packed 896 r0896Den 0 768 768 48 500 r0896Part0 r0896Part1
private theorem r0896S1536N1172 : Budget r0896Packed 896 r0896Den 1536 1172 593 := @join r0896Packed 896 r0896Den 1536 768 404 568 25 r0896Part2 r0896Part3
private theorem r0896S0N2708 : Budget r0896Packed 896 r0896Den 0 2708 1141 := @join r0896Packed 896 r0896Den 0 1536 1172 548 593 r0896S0N1536 r0896S1536N1172
theorem r0896 : (∑ j : Row, |coeff 896 j|) ≤ 8/10^11 :=
  close_row 896 (p:=r0896Packed) (d:=r0896Den) (b:=1141) r0896Bits r0896Scale (by decide) r0896S0N2708
#print axioms r0896
end HopfSpec.MixedReport.FrozenRows.RowBatch
