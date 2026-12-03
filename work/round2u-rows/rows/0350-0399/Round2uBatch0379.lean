import Round2uBatch0379P0
import Round2uBatch0379P1
import Round2uBatch0379P2
import Round2uBatch0379P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0379S0N1536 : Budget r0379Packed 379 r0379Den 0 1536 1177 := @join r0379Packed 379 r0379Den 0 768 768 436 741 r0379Part0 r0379Part1
private theorem r0379S1536N1172 : Budget r0379Packed 379 r0379Den 1536 1172 766 := @join r0379Packed 379 r0379Den 1536 768 404 741 25 r0379Part2 r0379Part3
private theorem r0379S0N2708 : Budget r0379Packed 379 r0379Den 0 2708 1943 := @join r0379Packed 379 r0379Den 0 1536 1172 1177 766 r0379S0N1536 r0379S1536N1172
theorem r0379 : (∑ j : Row, |coeff 379 j|) ≤ 8/10^11 :=
  close_row 379 (p:=r0379Packed) (d:=r0379Den) (b:=1943) r0379Bits r0379Scale (by decide) r0379S0N2708
#print axioms r0379
end HopfSpec.MixedReport.FrozenRows.RowBatch
