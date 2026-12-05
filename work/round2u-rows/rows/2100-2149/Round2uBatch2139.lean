import Round2uBatch2139P0
import Round2uBatch2139P1
import Round2uBatch2139P2
import Round2uBatch2139P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2139S0N1536 : Budget r2139Packed 2139 r2139Den 0 1536 96 := @join r2139Packed 2139 r2139Den 0 768 768 48 48 r2139Part0 r2139Part1
private theorem r2139S1536N1172 : Budget r2139Packed 2139 r2139Den 1536 1172 189 := @join r2139Packed 2139 r2139Den 1536 768 404 164 25 r2139Part2 r2139Part3
private theorem r2139S0N2708 : Budget r2139Packed 2139 r2139Den 0 2708 285 := @join r2139Packed 2139 r2139Den 0 1536 1172 96 189 r2139S0N1536 r2139S1536N1172
theorem r2139 : (∑ j : Row, |coeff 2139 j|) ≤ 8/10^11 :=
  close_row 2139 (p:=r2139Packed) (d:=r2139Den) (b:=285) r2139Bits r2139Scale (by decide) r2139S0N2708
#print axioms r2139
end HopfSpec.MixedReport.FrozenRows.RowBatch
