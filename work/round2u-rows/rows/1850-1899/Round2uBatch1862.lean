import Round2uBatch1862P0
import Round2uBatch1862P1
import Round2uBatch1862P2
import Round2uBatch1862P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1862S0N1536 : Budget r1862Packed 1862 r1862Den 0 1536 96 := @join r1862Packed 1862 r1862Den 0 768 768 48 48 r1862Part0 r1862Part1
private theorem r1862S1536N1172 : Budget r1862Packed 1862 r1862Den 1536 1172 1144 := @join r1862Packed 1862 r1862Den 1536 768 404 1119 25 r1862Part2 r1862Part3
private theorem r1862S0N2708 : Budget r1862Packed 1862 r1862Den 0 2708 1240 := @join r1862Packed 1862 r1862Den 0 1536 1172 96 1144 r1862S0N1536 r1862S1536N1172
theorem r1862 : (∑ j : Row, |coeff 1862 j|) ≤ 8/10^11 :=
  close_row 1862 (p:=r1862Packed) (d:=r1862Den) (b:=1240) r1862Bits r1862Scale (by decide) r1862S0N2708
#print axioms r1862
end HopfSpec.MixedReport.FrozenRows.RowBatch
