import Round2uBatch0526P0
import Round2uBatch0526P1
import Round2uBatch0526P2
import Round2uBatch0526P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0526S0N1536 : Budget r0526Packed 526 r0526Den 0 1536 3182 := @join r0526Packed 526 r0526Den 0 768 768 775 2407 r0526Part0 r0526Part1
private theorem r0526S1536N1172 : Budget r0526Packed 526 r0526Den 1536 1172 2323 := @join r0526Packed 526 r0526Den 1536 768 404 2298 25 r0526Part2 r0526Part3
private theorem r0526S0N2708 : Budget r0526Packed 526 r0526Den 0 2708 5505 := @join r0526Packed 526 r0526Den 0 1536 1172 3182 2323 r0526S0N1536 r0526S1536N1172
theorem r0526 : (∑ j : Row, |coeff 526 j|) ≤ 8/10^11 :=
  close_row 526 (p:=r0526Packed) (d:=r0526Den) (b:=5505) r0526Bits r0526Scale (by decide) r0526S0N2708
#print axioms r0526
end HopfSpec.MixedReport.FrozenRows.RowBatch
