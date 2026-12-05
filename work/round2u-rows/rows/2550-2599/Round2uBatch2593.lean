import Round2uBatch2593P0
import Round2uBatch2593P1
import Round2uBatch2593P2
import Round2uBatch2593P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2593S0N1536 : Budget r2593Packed 2593 r2593Den 0 1536 96 := @join r2593Packed 2593 r2593Den 0 768 768 48 48 r2593Part0 r2593Part1
private theorem r2593S1536N1172 : Budget r2593Packed 2593 r2593Den 1536 1172 2223 := @join r2593Packed 2593 r2593Den 1536 768 404 48 2175 r2593Part2 r2593Part3
private theorem r2593S0N2708 : Budget r2593Packed 2593 r2593Den 0 2708 2319 := @join r2593Packed 2593 r2593Den 0 1536 1172 96 2223 r2593S0N1536 r2593S1536N1172
theorem r2593 : (∑ j : Row, |coeff 2593 j|) ≤ 8/10^11 :=
  close_row 2593 (p:=r2593Packed) (d:=r2593Den) (b:=2319) r2593Bits r2593Scale (by decide) r2593S0N2708
#print axioms r2593
end HopfSpec.MixedReport.FrozenRows.RowBatch
