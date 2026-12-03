import Round2uBatch0162P0
import Round2uBatch0162P1
import Round2uBatch0162P2
import Round2uBatch0162P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0162S0N1536 : Budget r0162Packed 162 r0162Den 0 1536 4191 := @join r0162Packed 162 r0162Den 0 768 768 1869 2322 r0162Part0 r0162Part1
private theorem r0162S1536N1172 : Budget r0162Packed 162 r0162Den 1536 1172 2291 := @join r0162Packed 162 r0162Den 1536 768 404 2266 25 r0162Part2 r0162Part3
private theorem r0162S0N2708 : Budget r0162Packed 162 r0162Den 0 2708 6482 := @join r0162Packed 162 r0162Den 0 1536 1172 4191 2291 r0162S0N1536 r0162S1536N1172
theorem r0162 : (∑ j : Row, |coeff 162 j|) ≤ 8/10^11 :=
  close_row 162 (p:=r0162Packed) (d:=r0162Den) (b:=6482) r0162Bits r0162Scale (by decide) r0162S0N2708
#print axioms r0162
end HopfSpec.MixedReport.FrozenRows.RowBatch
