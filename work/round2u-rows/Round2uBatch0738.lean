import Round2uBatch0738P0
import Round2uBatch0738P1
import Round2uBatch0738P2
import Round2uBatch0738P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0738S0N1536 : Budget r0738Packed 738 r0738Den 0 1536 2511 := @join r0738Packed 738 r0738Den 0 768 768 185 2326 r0738Part0 r0738Part1
private theorem r0738S1536N1172 : Budget r0738Packed 738 r0738Den 1536 1172 2178 := @join r0738Packed 738 r0738Den 1536 768 404 2153 25 r0738Part2 r0738Part3
private theorem r0738S0N2708 : Budget r0738Packed 738 r0738Den 0 2708 4689 := @join r0738Packed 738 r0738Den 0 1536 1172 2511 2178 r0738S0N1536 r0738S1536N1172
theorem r0738 : (∑ j : Row, |coeff 738 j|) ≤ 8/10^11 :=
  close_row 738 (p:=r0738Packed) (d:=r0738Den) (b:=4689) r0738Bits r0738Scale (by decide) r0738S0N2708
#print axioms r0738
end HopfSpec.MixedReport.FrozenRows.RowBatch
