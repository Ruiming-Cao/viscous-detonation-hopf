import Round2uBatch2117P0
import Round2uBatch2117P1
import Round2uBatch2117P2
import Round2uBatch2117P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2117S0N1536 : Budget r2117Packed 2117 r2117Den 0 1536 96 := @join r2117Packed 2117 r2117Den 0 768 768 48 48 r2117Part0 r2117Part1
private theorem r2117S1536N1172 : Budget r2117Packed 2117 r2117Den 1536 1172 262 := @join r2117Packed 2117 r2117Den 1536 768 404 237 25 r2117Part2 r2117Part3
private theorem r2117S0N2708 : Budget r2117Packed 2117 r2117Den 0 2708 358 := @join r2117Packed 2117 r2117Den 0 1536 1172 96 262 r2117S0N1536 r2117S1536N1172
theorem r2117 : (∑ j : Row, |coeff 2117 j|) ≤ 8/10^11 :=
  close_row 2117 (p:=r2117Packed) (d:=r2117Den) (b:=358) r2117Bits r2117Scale (by decide) r2117S0N2708
#print axioms r2117
end HopfSpec.MixedReport.FrozenRows.RowBatch
