import Round2uBatch2189P0
import Round2uBatch2189P1
import Round2uBatch2189P2
import Round2uBatch2189P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2189S0N1536 : Budget r2189Packed 2189 r2189Den 0 1536 96 := @join r2189Packed 2189 r2189Den 0 768 768 48 48 r2189Part0 r2189Part1
private theorem r2189S1536N1172 : Budget r2189Packed 2189 r2189Den 1536 1172 177 := @join r2189Packed 2189 r2189Den 1536 768 404 151 26 r2189Part2 r2189Part3
private theorem r2189S0N2708 : Budget r2189Packed 2189 r2189Den 0 2708 273 := @join r2189Packed 2189 r2189Den 0 1536 1172 96 177 r2189S0N1536 r2189S1536N1172
theorem r2189 : (∑ j : Row, |coeff 2189 j|) ≤ 8/10^11 :=
  close_row 2189 (p:=r2189Packed) (d:=r2189Den) (b:=273) r2189Bits r2189Scale (by decide) r2189S0N2708
#print axioms r2189
end HopfSpec.MixedReport.FrozenRows.RowBatch
