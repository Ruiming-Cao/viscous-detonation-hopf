import Round2uBatch0842P0
import Round2uBatch0842P1
import Round2uBatch0842P2
import Round2uBatch0842P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0842S0N1536 : Budget r0842Packed 842 r0842Den 0 1536 2267 := @join r0842Packed 842 r0842Den 0 768 768 48 2219 r0842Part0 r0842Part1
private theorem r0842S1536N1172 : Budget r0842Packed 842 r0842Den 1536 1172 2468 := @join r0842Packed 842 r0842Den 1536 768 404 2441 27 r0842Part2 r0842Part3
private theorem r0842S0N2708 : Budget r0842Packed 842 r0842Den 0 2708 4735 := @join r0842Packed 842 r0842Den 0 1536 1172 2267 2468 r0842S0N1536 r0842S1536N1172
theorem r0842 : (∑ j : Row, |coeff 842 j|) ≤ 8/10^11 :=
  close_row 842 (p:=r0842Packed) (d:=r0842Den) (b:=4735) r0842Bits r0842Scale (by decide) r0842S0N2708
#print axioms r0842
end HopfSpec.MixedReport.FrozenRows.RowBatch
