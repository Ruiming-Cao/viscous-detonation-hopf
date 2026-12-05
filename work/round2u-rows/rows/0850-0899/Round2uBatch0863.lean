import Round2uBatch0863P0
import Round2uBatch0863P1
import Round2uBatch0863P2
import Round2uBatch0863P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0863S0N1536 : Budget r0863Packed 863 r0863Den 0 1536 780 := @join r0863Packed 863 r0863Den 0 768 768 48 732 r0863Part0 r0863Part1
private theorem r0863S1536N1172 : Budget r0863Packed 863 r0863Den 1536 1172 801 := @join r0863Packed 863 r0863Den 1536 768 404 776 25 r0863Part2 r0863Part3
private theorem r0863S0N2708 : Budget r0863Packed 863 r0863Den 0 2708 1581 := @join r0863Packed 863 r0863Den 0 1536 1172 780 801 r0863S0N1536 r0863S1536N1172
theorem r0863 : (∑ j : Row, |coeff 863 j|) ≤ 8/10^11 :=
  close_row 863 (p:=r0863Packed) (d:=r0863Den) (b:=1581) r0863Bits r0863Scale (by decide) r0863S0N2708
#print axioms r0863
end HopfSpec.MixedReport.FrozenRows.RowBatch
