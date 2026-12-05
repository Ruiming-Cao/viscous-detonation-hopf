import Round2uBatch1687P0
import Round2uBatch1687P1
import Round2uBatch1687P2
import Round2uBatch1687P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1687S0N1536 : Budget r1687Packed 1687 r1687Den 0 1536 96 := @join r1687Packed 1687 r1687Den 0 768 768 48 48 r1687Part0 r1687Part1
private theorem r1687S1536N1172 : Budget r1687Packed 1687 r1687Den 1536 1172 693 := @join r1687Packed 1687 r1687Den 1536 768 404 668 25 r1687Part2 r1687Part3
private theorem r1687S0N2708 : Budget r1687Packed 1687 r1687Den 0 2708 789 := @join r1687Packed 1687 r1687Den 0 1536 1172 96 693 r1687S0N1536 r1687S1536N1172
theorem r1687 : (∑ j : Row, |coeff 1687 j|) ≤ 8/10^11 :=
  close_row 1687 (p:=r1687Packed) (d:=r1687Den) (b:=789) r1687Bits r1687Scale (by decide) r1687S0N2708
#print axioms r1687
end HopfSpec.MixedReport.FrozenRows.RowBatch
