import Round2uBatch1475P0
import Round2uBatch1475P1
import Round2uBatch1475P2
import Round2uBatch1475P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1475S0N1536 : Budget r1475Packed 1475 r1475Den 0 1536 204 := @join r1475Packed 1475 r1475Den 0 768 768 48 156 r1475Part0 r1475Part1
private theorem r1475S1536N1172 : Budget r1475Packed 1475 r1475Den 1536 1172 781 := @join r1475Packed 1475 r1475Den 1536 768 404 756 25 r1475Part2 r1475Part3
private theorem r1475S0N2708 : Budget r1475Packed 1475 r1475Den 0 2708 985 := @join r1475Packed 1475 r1475Den 0 1536 1172 204 781 r1475S0N1536 r1475S1536N1172
theorem r1475 : (∑ j : Row, |coeff 1475 j|) ≤ 8/10^11 :=
  close_row 1475 (p:=r1475Packed) (d:=r1475Den) (b:=985) r1475Bits r1475Scale (by decide) r1475S0N2708
#print axioms r1475
end HopfSpec.MixedReport.FrozenRows.RowBatch
