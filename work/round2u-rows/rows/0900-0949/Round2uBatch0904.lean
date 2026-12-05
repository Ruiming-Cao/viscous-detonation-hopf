import Round2uBatch0904P0
import Round2uBatch0904P1
import Round2uBatch0904P2
import Round2uBatch0904P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0904S0N1536 : Budget r0904Packed 904 r0904Den 0 1536 540 := @join r0904Packed 904 r0904Den 0 768 768 48 492 r0904Part0 r0904Part1
private theorem r0904S1536N1172 : Budget r0904Packed 904 r0904Den 1536 1172 588 := @join r0904Packed 904 r0904Den 1536 768 404 563 25 r0904Part2 r0904Part3
private theorem r0904S0N2708 : Budget r0904Packed 904 r0904Den 0 2708 1128 := @join r0904Packed 904 r0904Den 0 1536 1172 540 588 r0904S0N1536 r0904S1536N1172
theorem r0904 : (∑ j : Row, |coeff 904 j|) ≤ 8/10^11 :=
  close_row 904 (p:=r0904Packed) (d:=r0904Den) (b:=1128) r0904Bits r0904Scale (by decide) r0904S0N2708
#print axioms r0904
end HopfSpec.MixedReport.FrozenRows.RowBatch
