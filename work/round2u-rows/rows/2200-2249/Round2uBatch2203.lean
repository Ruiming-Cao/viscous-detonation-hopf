import Round2uBatch2203P0
import Round2uBatch2203P1
import Round2uBatch2203P2
import Round2uBatch2203P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2203S0N1536 : Budget r2203Packed 2203 r2203Den 0 1536 96 := @join r2203Packed 2203 r2203Den 0 768 768 48 48 r2203Part0 r2203Part1
private theorem r2203S1536N1172 : Budget r2203Packed 2203 r2203Den 1536 1172 152 := @join r2203Packed 2203 r2203Den 1536 768 404 127 25 r2203Part2 r2203Part3
private theorem r2203S0N2708 : Budget r2203Packed 2203 r2203Den 0 2708 248 := @join r2203Packed 2203 r2203Den 0 1536 1172 96 152 r2203S0N1536 r2203S1536N1172
theorem r2203 : (∑ j : Row, |coeff 2203 j|) ≤ 8/10^11 :=
  close_row 2203 (p:=r2203Packed) (d:=r2203Den) (b:=248) r2203Bits r2203Scale (by decide) r2203S0N2708
#print axioms r2203
end HopfSpec.MixedReport.FrozenRows.RowBatch
