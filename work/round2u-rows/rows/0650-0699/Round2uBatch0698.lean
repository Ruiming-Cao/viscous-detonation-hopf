import Round2uBatch0698P0
import Round2uBatch0698P1
import Round2uBatch0698P2
import Round2uBatch0698P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0698S0N1536 : Budget r0698Packed 698 r0698Den 0 1536 2594 := @join r0698Packed 698 r0698Den 0 768 768 289 2305 r0698Part0 r0698Part1
private theorem r0698S1536N1172 : Budget r0698Packed 698 r0698Den 1536 1172 2217 := @join r0698Packed 698 r0698Den 1536 768 404 2191 26 r0698Part2 r0698Part3
private theorem r0698S0N2708 : Budget r0698Packed 698 r0698Den 0 2708 4811 := @join r0698Packed 698 r0698Den 0 1536 1172 2594 2217 r0698S0N1536 r0698S1536N1172
theorem r0698 : (∑ j : Row, |coeff 698 j|) ≤ 8/10^11 :=
  close_row 698 (p:=r0698Packed) (d:=r0698Den) (b:=4811) r0698Bits r0698Scale (by decide) r0698S0N2708
#print axioms r0698
end HopfSpec.MixedReport.FrozenRows.RowBatch
