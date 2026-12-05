import Round2uBatch2105P0
import Round2uBatch2105P1
import Round2uBatch2105P2
import Round2uBatch2105P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2105S0N1536 : Budget r2105Packed 2105 r2105Den 0 1536 96 := @join r2105Packed 2105 r2105Den 0 768 768 48 48 r2105Part0 r2105Part1
private theorem r2105S1536N1172 : Budget r2105Packed 2105 r2105Den 1536 1172 262 := @join r2105Packed 2105 r2105Den 1536 768 404 237 25 r2105Part2 r2105Part3
private theorem r2105S0N2708 : Budget r2105Packed 2105 r2105Den 0 2708 358 := @join r2105Packed 2105 r2105Den 0 1536 1172 96 262 r2105S0N1536 r2105S1536N1172
theorem r2105 : (∑ j : Row, |coeff 2105 j|) ≤ 8/10^11 :=
  close_row 2105 (p:=r2105Packed) (d:=r2105Den) (b:=358) r2105Bits r2105Scale (by decide) r2105S0N2708
#print axioms r2105
end HopfSpec.MixedReport.FrozenRows.RowBatch
