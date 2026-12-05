import Round2uBatch1730P0
import Round2uBatch1730P1
import Round2uBatch1730P2
import Round2uBatch1730P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1730S0N1536 : Budget r1730Packed 1730 r1730Den 0 1536 96 := @join r1730Packed 1730 r1730Den 0 768 768 48 48 r1730Part0 r1730Part1
private theorem r1730S1536N1172 : Budget r1730Packed 1730 r1730Den 1536 1172 1695 := @join r1730Packed 1730 r1730Den 1536 768 404 1669 26 r1730Part2 r1730Part3
private theorem r1730S0N2708 : Budget r1730Packed 1730 r1730Den 0 2708 1791 := @join r1730Packed 1730 r1730Den 0 1536 1172 96 1695 r1730S0N1536 r1730S1536N1172
theorem r1730 : (∑ j : Row, |coeff 1730 j|) ≤ 8/10^11 :=
  close_row 1730 (p:=r1730Packed) (d:=r1730Den) (b:=1791) r1730Bits r1730Scale (by decide) r1730S0N2708
#print axioms r1730
end HopfSpec.MixedReport.FrozenRows.RowBatch
