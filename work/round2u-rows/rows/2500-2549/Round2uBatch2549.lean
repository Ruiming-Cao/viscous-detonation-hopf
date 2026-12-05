import Round2uBatch2549P0
import Round2uBatch2549P1
import Round2uBatch2549P2
import Round2uBatch2549P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2549S0N1536 : Budget r2549Packed 2549 r2549Den 0 1536 96 := @join r2549Packed 2549 r2549Den 0 768 768 48 48 r2549Part0 r2549Part1
private theorem r2549S1536N1172 : Budget r2549Packed 2549 r2549Den 1536 1172 3479 := @join r2549Packed 2549 r2549Den 1536 768 404 48 3431 r2549Part2 r2549Part3
private theorem r2549S0N2708 : Budget r2549Packed 2549 r2549Den 0 2708 3575 := @join r2549Packed 2549 r2549Den 0 1536 1172 96 3479 r2549S0N1536 r2549S1536N1172
theorem r2549 : (∑ j : Row, |coeff 2549 j|) ≤ 8/10^11 :=
  close_row 2549 (p:=r2549Packed) (d:=r2549Den) (b:=3575) r2549Bits r2549Scale (by decide) r2549S0N2708
#print axioms r2549
end HopfSpec.MixedReport.FrozenRows.RowBatch
