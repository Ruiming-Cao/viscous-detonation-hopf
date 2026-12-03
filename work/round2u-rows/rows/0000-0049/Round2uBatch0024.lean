import Round2uBatch0024P0
import Round2uBatch0024P1
import Round2uBatch0024P2
import Round2uBatch0024P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0024S0N1536 : Budget r0024Packed 24 r0024Den 0 1536 1136 := @join r0024Packed 24 r0024Den 0 768 768 532 604 r0024Part0 r0024Part1
private theorem r0024S1536N1172 : Budget r0024Packed 24 r0024Den 1536 1172 634 := @join r0024Packed 24 r0024Den 1536 768 404 609 25 r0024Part2 r0024Part3
private theorem r0024S0N2708 : Budget r0024Packed 24 r0024Den 0 2708 1770 := @join r0024Packed 24 r0024Den 0 1536 1172 1136 634 r0024S0N1536 r0024S1536N1172
theorem r0024 : (∑ j : Row, |coeff 24 j|) ≤ 8/10^11 :=
  close_row 24 (p:=r0024Packed) (d:=r0024Den) (b:=1770) r0024Bits r0024Scale (by decide) r0024S0N2708
#print axioms r0024
end HopfSpec.MixedReport.FrozenRows.RowBatch
