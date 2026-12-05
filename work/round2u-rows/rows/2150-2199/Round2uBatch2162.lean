import Round2uBatch2162P0
import Round2uBatch2162P1
import Round2uBatch2162P2
import Round2uBatch2162P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2162S0N1536 : Budget r2162Packed 2162 r2162Den 0 1536 96 := @join r2162Packed 2162 r2162Den 0 768 768 48 48 r2162Part0 r2162Part1
private theorem r2162S1536N1172 : Budget r2162Packed 2162 r2162Den 1536 1172 242 := @join r2162Packed 2162 r2162Den 1536 768 404 217 25 r2162Part2 r2162Part3
private theorem r2162S0N2708 : Budget r2162Packed 2162 r2162Den 0 2708 338 := @join r2162Packed 2162 r2162Den 0 1536 1172 96 242 r2162S0N1536 r2162S1536N1172
theorem r2162 : (∑ j : Row, |coeff 2162 j|) ≤ 8/10^11 :=
  close_row 2162 (p:=r2162Packed) (d:=r2162Den) (b:=338) r2162Bits r2162Scale (by decide) r2162S0N2708
#print axioms r2162
end HopfSpec.MixedReport.FrozenRows.RowBatch
