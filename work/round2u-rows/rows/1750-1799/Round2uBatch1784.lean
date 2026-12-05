import Round2uBatch1784P0
import Round2uBatch1784P1
import Round2uBatch1784P2
import Round2uBatch1784P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1784S0N1536 : Budget r1784Packed 1784 r1784Den 0 1536 96 := @join r1784Packed 1784 r1784Den 0 768 768 48 48 r1784Part0 r1784Part1
private theorem r1784S1536N1172 : Budget r1784Packed 1784 r1784Den 1536 1172 371 := @join r1784Packed 1784 r1784Den 1536 768 404 346 25 r1784Part2 r1784Part3
private theorem r1784S0N2708 : Budget r1784Packed 1784 r1784Den 0 2708 467 := @join r1784Packed 1784 r1784Den 0 1536 1172 96 371 r1784S0N1536 r1784S1536N1172
theorem r1784 : (∑ j : Row, |coeff 1784 j|) ≤ 8/10^11 :=
  close_row 1784 (p:=r1784Packed) (d:=r1784Den) (b:=467) r1784Bits r1784Scale (by decide) r1784S0N2708
#print axioms r1784
end HopfSpec.MixedReport.FrozenRows.RowBatch
