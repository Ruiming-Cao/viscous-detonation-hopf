import Round2uBatch1684P0
import Round2uBatch1684P1
import Round2uBatch1684P2
import Round2uBatch1684P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1684S0N1536 : Budget r1684Packed 1684 r1684Den 0 1536 96 := @join r1684Packed 1684 r1684Den 0 768 768 48 48 r1684Part0 r1684Part1
private theorem r1684S1536N1172 : Budget r1684Packed 1684 r1684Den 1536 1172 492 := @join r1684Packed 1684 r1684Den 1536 768 404 467 25 r1684Part2 r1684Part3
private theorem r1684S0N2708 : Budget r1684Packed 1684 r1684Den 0 2708 588 := @join r1684Packed 1684 r1684Den 0 1536 1172 96 492 r1684S0N1536 r1684S1536N1172
theorem r1684 : (∑ j : Row, |coeff 1684 j|) ≤ 8/10^11 :=
  close_row 1684 (p:=r1684Packed) (d:=r1684Den) (b:=588) r1684Bits r1684Scale (by decide) r1684S0N2708
#print axioms r1684
end HopfSpec.MixedReport.FrozenRows.RowBatch
