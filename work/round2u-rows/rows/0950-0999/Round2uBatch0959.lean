import Round2uBatch0959P0
import Round2uBatch0959P1
import Round2uBatch0959P2
import Round2uBatch0959P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0959S0N1536 : Budget r0959Packed 959 r0959Den 0 1536 651 := @join r0959Packed 959 r0959Den 0 768 768 48 603 r0959Part0 r0959Part1
private theorem r0959S1536N1172 : Budget r0959Packed 959 r0959Den 1536 1172 782 := @join r0959Packed 959 r0959Den 1536 768 404 757 25 r0959Part2 r0959Part3
private theorem r0959S0N2708 : Budget r0959Packed 959 r0959Den 0 2708 1433 := @join r0959Packed 959 r0959Den 0 1536 1172 651 782 r0959S0N1536 r0959S1536N1172
theorem r0959 : (∑ j : Row, |coeff 959 j|) ≤ 8/10^11 :=
  close_row 959 (p:=r0959Packed) (d:=r0959Den) (b:=1433) r0959Bits r0959Scale (by decide) r0959S0N2708
#print axioms r0959
end HopfSpec.MixedReport.FrozenRows.RowBatch
