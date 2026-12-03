import Round2uBatch0355P0
import Round2uBatch0355P1
import Round2uBatch0355P2
import Round2uBatch0355P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0355S0N1536 : Budget r0355Packed 355 r0355Den 0 1536 1227 := @join r0355Packed 355 r0355Den 0 768 768 458 769 r0355Part0 r0355Part1
private theorem r0355S1536N1172 : Budget r0355Packed 355 r0355Den 1536 1172 784 := @join r0355Packed 355 r0355Den 1536 768 404 759 25 r0355Part2 r0355Part3
private theorem r0355S0N2708 : Budget r0355Packed 355 r0355Den 0 2708 2011 := @join r0355Packed 355 r0355Den 0 1536 1172 1227 784 r0355S0N1536 r0355S1536N1172
theorem r0355 : (∑ j : Row, |coeff 355 j|) ≤ 8/10^11 :=
  close_row 355 (p:=r0355Packed) (d:=r0355Den) (b:=2011) r0355Bits r0355Scale (by decide) r0355S0N2708
#print axioms r0355
end HopfSpec.MixedReport.FrozenRows.RowBatch
