import Round2uBatch0891P0
import Round2uBatch0891P1
import Round2uBatch0891P2
import Round2uBatch0891P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0891S0N1536 : Budget r0891Packed 891 r0891Den 0 1536 714 := @join r0891Packed 891 r0891Den 0 768 768 48 666 r0891Part0 r0891Part1
private theorem r0891S1536N1172 : Budget r0891Packed 891 r0891Den 1536 1172 782 := @join r0891Packed 891 r0891Den 1536 768 404 757 25 r0891Part2 r0891Part3
private theorem r0891S0N2708 : Budget r0891Packed 891 r0891Den 0 2708 1496 := @join r0891Packed 891 r0891Den 0 1536 1172 714 782 r0891S0N1536 r0891S1536N1172
theorem r0891 : (∑ j : Row, |coeff 891 j|) ≤ 8/10^11 :=
  close_row 891 (p:=r0891Packed) (d:=r0891Den) (b:=1496) r0891Bits r0891Scale (by decide) r0891S0N2708
#print axioms r0891
end HopfSpec.MixedReport.FrozenRows.RowBatch
