import Round2uBatch0599P0
import Round2uBatch0599P1
import Round2uBatch0599P2
import Round2uBatch0599P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0599S0N1536 : Budget r0599Packed 599 r0599Den 0 1536 1015 := @join r0599Packed 599 r0599Den 0 768 768 236 779 r0599Part0 r0599Part1
private theorem r0599S1536N1172 : Budget r0599Packed 599 r0599Den 1536 1172 801 := @join r0599Packed 599 r0599Den 1536 768 404 776 25 r0599Part2 r0599Part3
private theorem r0599S0N2708 : Budget r0599Packed 599 r0599Den 0 2708 1816 := @join r0599Packed 599 r0599Den 0 1536 1172 1015 801 r0599S0N1536 r0599S1536N1172
theorem r0599 : (∑ j : Row, |coeff 599 j|) ≤ 8/10^11 :=
  close_row 599 (p:=r0599Packed) (d:=r0599Den) (b:=1816) r0599Bits r0599Scale (by decide) r0599S0N2708
#print axioms r0599
end HopfSpec.MixedReport.FrozenRows.RowBatch
