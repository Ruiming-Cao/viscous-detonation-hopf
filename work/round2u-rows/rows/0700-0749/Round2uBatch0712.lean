import Round2uBatch0712P0
import Round2uBatch0712P1
import Round2uBatch0712P2
import Round2uBatch0712P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0712S0N1536 : Budget r0712Packed 712 r0712Den 0 1536 690 := @join r0712Packed 712 r0712Den 0 768 768 91 599 r0712Part0 r0712Part1
private theorem r0712S1536N1172 : Budget r0712Packed 712 r0712Den 1536 1172 604 := @join r0712Packed 712 r0712Den 1536 768 404 579 25 r0712Part2 r0712Part3
private theorem r0712S0N2708 : Budget r0712Packed 712 r0712Den 0 2708 1294 := @join r0712Packed 712 r0712Den 0 1536 1172 690 604 r0712S0N1536 r0712S1536N1172
theorem r0712 : (∑ j : Row, |coeff 712 j|) ≤ 8/10^11 :=
  close_row 712 (p:=r0712Packed) (d:=r0712Den) (b:=1294) r0712Bits r0712Scale (by decide) r0712S0N2708
#print axioms r0712
end HopfSpec.MixedReport.FrozenRows.RowBatch
