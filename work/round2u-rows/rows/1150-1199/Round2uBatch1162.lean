import Round2uBatch1162P0
import Round2uBatch1162P1
import Round2uBatch1162P2
import Round2uBatch1162P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1162S0N1536 : Budget r1162Packed 1162 r1162Den 0 1536 1301 := @join r1162Packed 1162 r1162Den 0 768 768 48 1253 r1162Part0 r1162Part1
private theorem r1162S1536N1172 : Budget r1162Packed 1162 r1162Den 1536 1172 2274 := @join r1162Packed 1162 r1162Den 1536 768 404 2249 25 r1162Part2 r1162Part3
private theorem r1162S0N2708 : Budget r1162Packed 1162 r1162Den 0 2708 3575 := @join r1162Packed 1162 r1162Den 0 1536 1172 1301 2274 r1162S0N1536 r1162S1536N1172
theorem r1162 : (∑ j : Row, |coeff 1162 j|) ≤ 8/10^11 :=
  close_row 1162 (p:=r1162Packed) (d:=r1162Den) (b:=3575) r1162Bits r1162Scale (by decide) r1162S0N2708
#print axioms r1162
end HopfSpec.MixedReport.FrozenRows.RowBatch
