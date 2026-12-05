import Round2uBatch1738P0
import Round2uBatch1738P1
import Round2uBatch1738P2
import Round2uBatch1738P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1738S0N1536 : Budget r1738Packed 1738 r1738Den 0 1536 96 := @join r1738Packed 1738 r1738Den 0 768 768 48 48 r1738Part0 r1738Part1
private theorem r1738S1536N1172 : Budget r1738Packed 1738 r1738Den 1536 1172 1686 := @join r1738Packed 1738 r1738Den 1536 768 404 1660 26 r1738Part2 r1738Part3
private theorem r1738S0N2708 : Budget r1738Packed 1738 r1738Den 0 2708 1782 := @join r1738Packed 1738 r1738Den 0 1536 1172 96 1686 r1738S0N1536 r1738S1536N1172
theorem r1738 : (∑ j : Row, |coeff 1738 j|) ≤ 8/10^11 :=
  close_row 1738 (p:=r1738Packed) (d:=r1738Den) (b:=1782) r1738Bits r1738Scale (by decide) r1738S0N2708
#print axioms r1738
end HopfSpec.MixedReport.FrozenRows.RowBatch
