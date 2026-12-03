import Round2uBatch0713P0
import Round2uBatch0713P1
import Round2uBatch0713P2
import Round2uBatch0713P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0713S0N1536 : Budget r0713Packed 713 r0713Den 0 1536 1547 := @join r0713Packed 713 r0713Den 0 768 768 162 1385 r0713Part0 r0713Part1
private theorem r0713S1536N1172 : Budget r0713Packed 713 r0713Den 1536 1172 1366 := @join r0713Packed 713 r0713Den 1536 768 404 1341 25 r0713Part2 r0713Part3
private theorem r0713S0N2708 : Budget r0713Packed 713 r0713Den 0 2708 2913 := @join r0713Packed 713 r0713Den 0 1536 1172 1547 1366 r0713S0N1536 r0713S1536N1172
theorem r0713 : (∑ j : Row, |coeff 713 j|) ≤ 8/10^11 :=
  close_row 713 (p:=r0713Packed) (d:=r0713Den) (b:=2913) r0713Bits r0713Scale (by decide) r0713S0N2708
#print axioms r0713
end HopfSpec.MixedReport.FrozenRows.RowBatch
