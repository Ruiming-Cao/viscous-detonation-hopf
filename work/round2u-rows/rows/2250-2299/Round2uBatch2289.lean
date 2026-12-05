import Round2uBatch2289P0
import Round2uBatch2289P1
import Round2uBatch2289P2
import Round2uBatch2289P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2289S0N1536 : Budget r2289Packed 2289 r2289Den 0 1536 96 := @join r2289Packed 2289 r2289Den 0 768 768 48 48 r2289Part0 r2289Part1
private theorem r2289S1536N1172 : Budget r2289Packed 2289 r2289Den 1536 1172 199 := @join r2289Packed 2289 r2289Den 1536 768 404 80 119 r2289Part2 r2289Part3
private theorem r2289S0N2708 : Budget r2289Packed 2289 r2289Den 0 2708 295 := @join r2289Packed 2289 r2289Den 0 1536 1172 96 199 r2289S0N1536 r2289S1536N1172
theorem r2289 : (∑ j : Row, |coeff 2289 j|) ≤ 8/10^11 :=
  close_row 2289 (p:=r2289Packed) (d:=r2289Den) (b:=295) r2289Bits r2289Scale (by decide) r2289S0N2708
#print axioms r2289
end HopfSpec.MixedReport.FrozenRows.RowBatch
