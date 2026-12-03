import Round2uBatch0729P0
import Round2uBatch0729P1
import Round2uBatch0729P2
import Round2uBatch0729P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0729S0N1536 : Budget r0729Packed 729 r0729Den 0 1536 1432 := @join r0729Packed 729 r0729Den 0 768 768 139 1293 r0729Part0 r0729Part1
private theorem r0729S1536N1172 : Budget r0729Packed 729 r0729Den 1536 1172 1469 := @join r0729Packed 729 r0729Den 1536 768 404 1444 25 r0729Part2 r0729Part3
private theorem r0729S0N2708 : Budget r0729Packed 729 r0729Den 0 2708 2901 := @join r0729Packed 729 r0729Den 0 1536 1172 1432 1469 r0729S0N1536 r0729S1536N1172
theorem r0729 : (∑ j : Row, |coeff 729 j|) ≤ 8/10^11 :=
  close_row 729 (p:=r0729Packed) (d:=r0729Den) (b:=2901) r0729Bits r0729Scale (by decide) r0729S0N2708
#print axioms r0729
end HopfSpec.MixedReport.FrozenRows.RowBatch
