import Round2uBatch1127P0
import Round2uBatch1127P1
import Round2uBatch1127P2
import Round2uBatch1127P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1127S0N1536 : Budget r1127Packed 1127 r1127Den 0 1536 564 := @join r1127Packed 1127 r1127Den 0 768 768 48 516 r1127Part0 r1127Part1
private theorem r1127S1536N1172 : Budget r1127Packed 1127 r1127Den 1536 1172 789 := @join r1127Packed 1127 r1127Den 1536 768 404 764 25 r1127Part2 r1127Part3
private theorem r1127S0N2708 : Budget r1127Packed 1127 r1127Den 0 2708 1353 := @join r1127Packed 1127 r1127Den 0 1536 1172 564 789 r1127S0N1536 r1127S1536N1172
theorem r1127 : (∑ j : Row, |coeff 1127 j|) ≤ 8/10^11 :=
  close_row 1127 (p:=r1127Packed) (d:=r1127Den) (b:=1353) r1127Bits r1127Scale (by decide) r1127S0N2708
#print axioms r1127
end HopfSpec.MixedReport.FrozenRows.RowBatch
