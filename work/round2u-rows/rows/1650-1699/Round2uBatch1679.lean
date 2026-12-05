import Round2uBatch1679P0
import Round2uBatch1679P1
import Round2uBatch1679P2
import Round2uBatch1679P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1679S0N1536 : Budget r1679Packed 1679 r1679Den 0 1536 96 := @join r1679Packed 1679 r1679Den 0 768 768 48 48 r1679Part0 r1679Part1
private theorem r1679S1536N1172 : Budget r1679Packed 1679 r1679Den 1536 1172 640 := @join r1679Packed 1679 r1679Den 1536 768 404 615 25 r1679Part2 r1679Part3
private theorem r1679S0N2708 : Budget r1679Packed 1679 r1679Den 0 2708 736 := @join r1679Packed 1679 r1679Den 0 1536 1172 96 640 r1679S0N1536 r1679S1536N1172
theorem r1679 : (∑ j : Row, |coeff 1679 j|) ≤ 8/10^11 :=
  close_row 1679 (p:=r1679Packed) (d:=r1679Den) (b:=736) r1679Bits r1679Scale (by decide) r1679S0N2708
#print axioms r1679
end HopfSpec.MixedReport.FrozenRows.RowBatch
