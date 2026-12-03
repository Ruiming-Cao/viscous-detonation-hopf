import Round2uBatch0735P0
import Round2uBatch0735P1
import Round2uBatch0735P2
import Round2uBatch0735P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0735S0N1536 : Budget r0735Packed 735 r0735Den 0 1536 861 := @join r0735Packed 735 r0735Den 0 768 768 117 744 r0735Part0 r0735Part1
private theorem r0735S1536N1172 : Budget r0735Packed 735 r0735Den 1536 1172 778 := @join r0735Packed 735 r0735Den 1536 768 404 753 25 r0735Part2 r0735Part3
private theorem r0735S0N2708 : Budget r0735Packed 735 r0735Den 0 2708 1639 := @join r0735Packed 735 r0735Den 0 1536 1172 861 778 r0735S0N1536 r0735S1536N1172
theorem r0735 : (∑ j : Row, |coeff 735 j|) ≤ 8/10^11 :=
  close_row 735 (p:=r0735Packed) (d:=r0735Den) (b:=1639) r0735Bits r0735Scale (by decide) r0735S0N2708
#print axioms r0735
end HopfSpec.MixedReport.FrozenRows.RowBatch
