import Round2uBatch1698P0
import Round2uBatch1698P1
import Round2uBatch1698P2
import Round2uBatch1698P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1698S0N1536 : Budget r1698Packed 1698 r1698Den 0 1536 96 := @join r1698Packed 1698 r1698Den 0 768 768 48 48 r1698Part0 r1698Part1
private theorem r1698S1536N1172 : Budget r1698Packed 1698 r1698Den 1536 1172 1971 := @join r1698Packed 1698 r1698Den 1536 768 404 1946 25 r1698Part2 r1698Part3
private theorem r1698S0N2708 : Budget r1698Packed 1698 r1698Den 0 2708 2067 := @join r1698Packed 1698 r1698Den 0 1536 1172 96 1971 r1698S0N1536 r1698S1536N1172
theorem r1698 : (∑ j : Row, |coeff 1698 j|) ≤ 8/10^11 :=
  close_row 1698 (p:=r1698Packed) (d:=r1698Den) (b:=2067) r1698Bits r1698Scale (by decide) r1698S0N2708
#print axioms r1698
end HopfSpec.MixedReport.FrozenRows.RowBatch
