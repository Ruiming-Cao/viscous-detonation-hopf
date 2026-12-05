import Round2uBatch0947P0
import Round2uBatch0947P1
import Round2uBatch0947P2
import Round2uBatch0947P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0947S0N1536 : Budget r0947Packed 947 r0947Den 0 1536 667 := @join r0947Packed 947 r0947Den 0 768 768 48 619 r0947Part0 r0947Part1
private theorem r0947S1536N1172 : Budget r0947Packed 947 r0947Den 1536 1172 789 := @join r0947Packed 947 r0947Den 1536 768 404 764 25 r0947Part2 r0947Part3
private theorem r0947S0N2708 : Budget r0947Packed 947 r0947Den 0 2708 1456 := @join r0947Packed 947 r0947Den 0 1536 1172 667 789 r0947S0N1536 r0947S1536N1172
theorem r0947 : (∑ j : Row, |coeff 947 j|) ≤ 8/10^11 :=
  close_row 947 (p:=r0947Packed) (d:=r0947Den) (b:=1456) r0947Bits r0947Scale (by decide) r0947S0N2708
#print axioms r0947
end HopfSpec.MixedReport.FrozenRows.RowBatch
