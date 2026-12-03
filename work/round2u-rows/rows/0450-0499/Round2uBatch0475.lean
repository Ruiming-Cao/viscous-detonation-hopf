import Round2uBatch0475P0
import Round2uBatch0475P1
import Round2uBatch0475P2
import Round2uBatch0475P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0475S0N1536 : Budget r0475Packed 475 r0475Den 0 1536 1128 := @join r0475Packed 475 r0475Den 0 768 768 353 775 r0475Part0 r0475Part1
private theorem r0475S1536N1172 : Budget r0475Packed 475 r0475Den 1536 1172 794 := @join r0475Packed 475 r0475Den 1536 768 404 769 25 r0475Part2 r0475Part3
private theorem r0475S0N2708 : Budget r0475Packed 475 r0475Den 0 2708 1922 := @join r0475Packed 475 r0475Den 0 1536 1172 1128 794 r0475S0N1536 r0475S1536N1172
theorem r0475 : (∑ j : Row, |coeff 475 j|) ≤ 8/10^11 :=
  close_row 475 (p:=r0475Packed) (d:=r0475Den) (b:=1922) r0475Bits r0475Scale (by decide) r0475S0N2708
#print axioms r0475
end HopfSpec.MixedReport.FrozenRows.RowBatch
