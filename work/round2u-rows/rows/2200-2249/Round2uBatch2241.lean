import Round2uBatch2241P0
import Round2uBatch2241P1
import Round2uBatch2241P2
import Round2uBatch2241P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2241S0N1536 : Budget r2241Packed 2241 r2241Den 0 1536 96 := @join r2241Packed 2241 r2241Den 0 768 768 48 48 r2241Part0 r2241Part1
private theorem r2241S1536N1172 : Budget r2241Packed 2241 r2241Den 1536 1172 169 := @join r2241Packed 2241 r2241Den 1536 768 404 124 45 r2241Part2 r2241Part3
private theorem r2241S0N2708 : Budget r2241Packed 2241 r2241Den 0 2708 265 := @join r2241Packed 2241 r2241Den 0 1536 1172 96 169 r2241S0N1536 r2241S1536N1172
theorem r2241 : (∑ j : Row, |coeff 2241 j|) ≤ 8/10^11 :=
  close_row 2241 (p:=r2241Packed) (d:=r2241Den) (b:=265) r2241Bits r2241Scale (by decide) r2241S0N2708
#print axioms r2241
end HopfSpec.MixedReport.FrozenRows.RowBatch
