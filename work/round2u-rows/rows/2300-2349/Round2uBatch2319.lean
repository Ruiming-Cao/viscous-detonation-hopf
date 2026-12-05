import Round2uBatch2319P0
import Round2uBatch2319P1
import Round2uBatch2319P2
import Round2uBatch2319P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2319S0N1536 : Budget r2319Packed 2319 r2319Den 0 1536 96 := @join r2319Packed 2319 r2319Den 0 768 768 48 48 r2319Part0 r2319Part1
private theorem r2319S1536N1172 : Budget r2319Packed 2319 r2319Den 1536 1172 238 := @join r2319Packed 2319 r2319Den 1536 768 404 55 183 r2319Part2 r2319Part3
private theorem r2319S0N2708 : Budget r2319Packed 2319 r2319Den 0 2708 334 := @join r2319Packed 2319 r2319Den 0 1536 1172 96 238 r2319S0N1536 r2319S1536N1172
theorem r2319 : (∑ j : Row, |coeff 2319 j|) ≤ 8/10^11 :=
  close_row 2319 (p:=r2319Packed) (d:=r2319Den) (b:=334) r2319Bits r2319Scale (by decide) r2319S0N2708
#print axioms r2319
end HopfSpec.MixedReport.FrozenRows.RowBatch
