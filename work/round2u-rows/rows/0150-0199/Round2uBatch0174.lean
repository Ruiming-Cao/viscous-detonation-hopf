import Round2uBatch0174P0
import Round2uBatch0174P1
import Round2uBatch0174P2
import Round2uBatch0174P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0174S0N1536 : Budget r0174Packed 174 r0174Den 0 1536 4097 := @join r0174Packed 174 r0174Den 0 768 768 1845 2252 r0174Part0 r0174Part1
private theorem r0174S1536N1172 : Budget r0174Packed 174 r0174Den 1536 1172 2439 := @join r0174Packed 174 r0174Den 1536 768 404 2413 26 r0174Part2 r0174Part3
private theorem r0174S0N2708 : Budget r0174Packed 174 r0174Den 0 2708 6536 := @join r0174Packed 174 r0174Den 0 1536 1172 4097 2439 r0174S0N1536 r0174S1536N1172
theorem r0174 : (∑ j : Row, |coeff 174 j|) ≤ 8/10^11 :=
  close_row 174 (p:=r0174Packed) (d:=r0174Den) (b:=6536) r0174Bits r0174Scale (by decide) r0174S0N2708
#print axioms r0174
end HopfSpec.MixedReport.FrozenRows.RowBatch
