import Round2uBatch0979P0
import Round2uBatch0979P1
import Round2uBatch0979P2
import Round2uBatch0979P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0979S0N1536 : Budget r0979Packed 979 r0979Den 0 1536 693 := @join r0979Packed 979 r0979Den 0 768 768 48 645 r0979Part0 r0979Part1
private theorem r0979S1536N1172 : Budget r0979Packed 979 r0979Den 1536 1172 788 := @join r0979Packed 979 r0979Den 1536 768 404 763 25 r0979Part2 r0979Part3
private theorem r0979S0N2708 : Budget r0979Packed 979 r0979Den 0 2708 1481 := @join r0979Packed 979 r0979Den 0 1536 1172 693 788 r0979S0N1536 r0979S1536N1172
theorem r0979 : (∑ j : Row, |coeff 979 j|) ≤ 8/10^11 :=
  close_row 979 (p:=r0979Packed) (d:=r0979Den) (b:=1481) r0979Bits r0979Scale (by decide) r0979S0N2708
#print axioms r0979
end HopfSpec.MixedReport.FrozenRows.RowBatch
