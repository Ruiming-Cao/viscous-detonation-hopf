import Round2uBatch2224P0
import Round2uBatch2224P1
import Round2uBatch2224P2
import Round2uBatch2224P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2224S0N1536 : Budget r2224Packed 2224 r2224Den 0 1536 96 := @join r2224Packed 2224 r2224Den 0 768 768 48 48 r2224Part0 r2224Part1
private theorem r2224S1536N1172 : Budget r2224Packed 2224 r2224Den 1536 1172 104 := @join r2224Packed 2224 r2224Den 1536 768 404 78 26 r2224Part2 r2224Part3
private theorem r2224S0N2708 : Budget r2224Packed 2224 r2224Den 0 2708 200 := @join r2224Packed 2224 r2224Den 0 1536 1172 96 104 r2224S0N1536 r2224S1536N1172
theorem r2224 : (∑ j : Row, |coeff 2224 j|) ≤ 8/10^11 :=
  close_row 2224 (p:=r2224Packed) (d:=r2224Den) (b:=200) r2224Bits r2224Scale (by decide) r2224S0N2708
#print axioms r2224
end HopfSpec.MixedReport.FrozenRows.RowBatch
