import Round2uBatch0754P0
import Round2uBatch0754P1
import Round2uBatch0754P2
import Round2uBatch0754P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0754S0N1536 : Budget r0754Packed 754 r0754Den 0 1536 2431 := @join r0754Packed 754 r0754Den 0 768 768 143 2288 r0754Part0 r0754Part1
private theorem r0754S1536N1172 : Budget r0754Packed 754 r0754Den 1536 1172 2198 := @join r0754Packed 754 r0754Den 1536 768 404 2172 26 r0754Part2 r0754Part3
private theorem r0754S0N2708 : Budget r0754Packed 754 r0754Den 0 2708 4629 := @join r0754Packed 754 r0754Den 0 1536 1172 2431 2198 r0754S0N1536 r0754S1536N1172
theorem r0754 : (∑ j : Row, |coeff 754 j|) ≤ 8/10^11 :=
  close_row 754 (p:=r0754Packed) (d:=r0754Den) (b:=4629) r0754Bits r0754Scale (by decide) r0754S0N2708
#print axioms r0754
end HopfSpec.MixedReport.FrozenRows.RowBatch
