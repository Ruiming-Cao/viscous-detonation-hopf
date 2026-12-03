import Round2uBatch0326P0
import Round2uBatch0326P1
import Round2uBatch0326P2
import Round2uBatch0326P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0326S0N1536 : Budget r0326Packed 326 r0326Den 0 1536 3671 := @join r0326Packed 326 r0326Den 0 768 768 1347 2324 r0326Part0 r0326Part1
private theorem r0326S1536N1172 : Budget r0326Packed 326 r0326Den 1536 1172 2291 := @join r0326Packed 326 r0326Den 1536 768 404 2266 25 r0326Part2 r0326Part3
private theorem r0326S0N2708 : Budget r0326Packed 326 r0326Den 0 2708 5962 := @join r0326Packed 326 r0326Den 0 1536 1172 3671 2291 r0326S0N1536 r0326S1536N1172
theorem r0326 : (∑ j : Row, |coeff 326 j|) ≤ 8/10^11 :=
  close_row 326 (p:=r0326Packed) (d:=r0326Den) (b:=5962) r0326Bits r0326Scale (by decide) r0326S0N2708
#print axioms r0326
end HopfSpec.MixedReport.FrozenRows.RowBatch
