import Round2uBatch2197P0
import Round2uBatch2197P1
import Round2uBatch2197P2
import Round2uBatch2197P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2197S0N1536 : Budget r2197Packed 2197 r2197Den 0 1536 96 := @join r2197Packed 2197 r2197Den 0 768 768 48 48 r2197Part0 r2197Part1
private theorem r2197S1536N1172 : Budget r2197Packed 2197 r2197Den 1536 1172 161 := @join r2197Packed 2197 r2197Den 1536 768 404 133 28 r2197Part2 r2197Part3
private theorem r2197S0N2708 : Budget r2197Packed 2197 r2197Den 0 2708 257 := @join r2197Packed 2197 r2197Den 0 1536 1172 96 161 r2197S0N1536 r2197S1536N1172
theorem r2197 : (∑ j : Row, |coeff 2197 j|) ≤ 8/10^11 :=
  close_row 2197 (p:=r2197Packed) (d:=r2197Den) (b:=257) r2197Bits r2197Scale (by decide) r2197S0N2708
#print axioms r2197
end HopfSpec.MixedReport.FrozenRows.RowBatch
