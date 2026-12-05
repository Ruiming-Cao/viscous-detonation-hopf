import Round2uBatch2186P0
import Round2uBatch2186P1
import Round2uBatch2186P2
import Round2uBatch2186P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2186S0N1536 : Budget r2186Packed 2186 r2186Den 0 1536 96 := @join r2186Packed 2186 r2186Den 0 768 768 48 48 r2186Part0 r2186Part1
private theorem r2186S1536N1172 : Budget r2186Packed 2186 r2186Den 1536 1172 208 := @join r2186Packed 2186 r2186Den 1536 768 404 178 30 r2186Part2 r2186Part3
private theorem r2186S0N2708 : Budget r2186Packed 2186 r2186Den 0 2708 304 := @join r2186Packed 2186 r2186Den 0 1536 1172 96 208 r2186S0N1536 r2186S1536N1172
theorem r2186 : (∑ j : Row, |coeff 2186 j|) ≤ 8/10^11 :=
  close_row 2186 (p:=r2186Packed) (d:=r2186Den) (b:=304) r2186Bits r2186Scale (by decide) r2186S0N2708
#print axioms r2186
end HopfSpec.MixedReport.FrozenRows.RowBatch
