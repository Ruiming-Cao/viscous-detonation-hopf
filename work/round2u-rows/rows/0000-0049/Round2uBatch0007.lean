import Round2uBatch0007P0
import Round2uBatch0007P1
import Round2uBatch0007P2
import Round2uBatch0007P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0007S0N1536 : Budget r0007Packed 7 r0007Den 0 1536 1469 := @join r0007Packed 7 r0007Den 0 768 768 735 734 r0007Part0 r0007Part1
private theorem r0007S1536N1172 : Budget r0007Packed 7 r0007Den 1536 1172 779 := @join r0007Packed 7 r0007Den 1536 768 404 754 25 r0007Part2 r0007Part3
private theorem r0007S0N2708 : Budget r0007Packed 7 r0007Den 0 2708 2248 := @join r0007Packed 7 r0007Den 0 1536 1172 1469 779 r0007S0N1536 r0007S1536N1172
theorem r0007 : (∑ j : Row, |coeff 7 j|) ≤ 8/10^11 :=
  close_row 7 (p:=r0007Packed) (d:=r0007Den) (b:=2248) r0007Bits r0007Scale (by decide) r0007S0N2708
#print axioms r0007
end HopfSpec.MixedReport.FrozenRows.RowBatch
