import Round2uBatch2509P0
import Round2uBatch2509P1
import Round2uBatch2509P2
import Round2uBatch2509P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2509S0N1536 : Budget r2509Packed 2509 r2509Den 0 1536 96 := @join r2509Packed 2509 r2509Den 0 768 768 48 48 r2509Part0 r2509Part1
private theorem r2509S1536N1172 : Budget r2509Packed 2509 r2509Den 1536 1172 3433 := @join r2509Packed 2509 r2509Den 1536 768 404 48 3385 r2509Part2 r2509Part3
private theorem r2509S0N2708 : Budget r2509Packed 2509 r2509Den 0 2708 3529 := @join r2509Packed 2509 r2509Den 0 1536 1172 96 3433 r2509S0N1536 r2509S1536N1172
theorem r2509 : (∑ j : Row, |coeff 2509 j|) ≤ 8/10^11 :=
  close_row 2509 (p:=r2509Packed) (d:=r2509Den) (b:=3529) r2509Bits r2509Scale (by decide) r2509S0N2708
#print axioms r2509
end HopfSpec.MixedReport.FrozenRows.RowBatch
