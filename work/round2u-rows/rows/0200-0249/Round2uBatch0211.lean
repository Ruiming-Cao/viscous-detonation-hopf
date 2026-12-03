import Round2uBatch0211P0
import Round2uBatch0211P1
import Round2uBatch0211P2
import Round2uBatch0211P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0211S0N1536 : Budget r0211Packed 211 r0211Den 0 1536 1343 := @join r0211Packed 211 r0211Den 0 768 768 593 750 r0211Part0 r0211Part1
private theorem r0211S1536N1172 : Budget r0211Packed 211 r0211Den 1536 1172 797 := @join r0211Packed 211 r0211Den 1536 768 404 772 25 r0211Part2 r0211Part3
private theorem r0211S0N2708 : Budget r0211Packed 211 r0211Den 0 2708 2140 := @join r0211Packed 211 r0211Den 0 1536 1172 1343 797 r0211S0N1536 r0211S1536N1172
theorem r0211 : (∑ j : Row, |coeff 211 j|) ≤ 8/10^11 :=
  close_row 211 (p:=r0211Packed) (d:=r0211Den) (b:=2140) r0211Bits r0211Scale (by decide) r0211S0N2708
#print axioms r0211
end HopfSpec.MixedReport.FrozenRows.RowBatch
