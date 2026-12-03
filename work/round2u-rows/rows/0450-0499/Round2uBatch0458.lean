import Round2uBatch0458P0
import Round2uBatch0458P1
import Round2uBatch0458P2
import Round2uBatch0458P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0458S0N1536 : Budget r0458Packed 458 r0458Den 0 1536 3334 := @join r0458Packed 458 r0458Den 0 768 768 983 2351 r0458Part0 r0458Part1
private theorem r0458S1536N1172 : Budget r0458Packed 458 r0458Den 1536 1172 2364 := @join r0458Packed 458 r0458Den 1536 768 404 2339 25 r0458Part2 r0458Part3
private theorem r0458S0N2708 : Budget r0458Packed 458 r0458Den 0 2708 5698 := @join r0458Packed 458 r0458Den 0 1536 1172 3334 2364 r0458S0N1536 r0458S1536N1172
theorem r0458 : (∑ j : Row, |coeff 458 j|) ≤ 8/10^11 :=
  close_row 458 (p:=r0458Packed) (d:=r0458Den) (b:=5698) r0458Bits r0458Scale (by decide) r0458S0N2708
#print axioms r0458
end HopfSpec.MixedReport.FrozenRows.RowBatch
