import Round2uBatch2040P0
import Round2uBatch2040P1
import Round2uBatch2040P2
import Round2uBatch2040P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2040S0N1536 : Budget r2040Packed 2040 r2040Den 0 1536 96 := @join r2040Packed 2040 r2040Den 0 768 768 48 48 r2040Part0 r2040Part1
private theorem r2040S1536N1172 : Budget r2040Packed 2040 r2040Den 1536 1172 208 := @join r2040Packed 2040 r2040Den 1536 768 404 183 25 r2040Part2 r2040Part3
private theorem r2040S0N2708 : Budget r2040Packed 2040 r2040Den 0 2708 304 := @join r2040Packed 2040 r2040Den 0 1536 1172 96 208 r2040S0N1536 r2040S1536N1172
theorem r2040 : (∑ j : Row, |coeff 2040 j|) ≤ 8/10^11 :=
  close_row 2040 (p:=r2040Packed) (d:=r2040Den) (b:=304) r2040Bits r2040Scale (by decide) r2040S0N2708
#print axioms r2040
end HopfSpec.MixedReport.FrozenRows.RowBatch
