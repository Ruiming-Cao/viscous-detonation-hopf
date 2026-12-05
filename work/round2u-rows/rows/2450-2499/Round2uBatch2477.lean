import Round2uBatch2477P0
import Round2uBatch2477P1
import Round2uBatch2477P2
import Round2uBatch2477P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2477S0N1536 : Budget r2477Packed 2477 r2477Den 0 1536 96 := @join r2477Packed 2477 r2477Den 0 768 768 48 48 r2477Part0 r2477Part1
private theorem r2477S1536N1172 : Budget r2477Packed 2477 r2477Den 1536 1172 3342 := @join r2477Packed 2477 r2477Den 1536 768 404 48 3294 r2477Part2 r2477Part3
private theorem r2477S0N2708 : Budget r2477Packed 2477 r2477Den 0 2708 3438 := @join r2477Packed 2477 r2477Den 0 1536 1172 96 3342 r2477S0N1536 r2477S1536N1172
theorem r2477 : (∑ j : Row, |coeff 2477 j|) ≤ 8/10^11 :=
  close_row 2477 (p:=r2477Packed) (d:=r2477Den) (b:=3438) r2477Bits r2477Scale (by decide) r2477S0N2708
#print axioms r2477
end HopfSpec.MixedReport.FrozenRows.RowBatch
