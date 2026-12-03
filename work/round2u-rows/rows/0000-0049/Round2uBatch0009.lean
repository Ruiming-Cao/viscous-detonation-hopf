import Round2uBatch0009P0
import Round2uBatch0009P1
import Round2uBatch0009P2
import Round2uBatch0009P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0009S0N1536 : Budget r0009Packed 9 r0009Den 0 1536 2637 := @join r0009Packed 9 r0009Den 0 768 768 1242 1395 r0009Part0 r0009Part1
private theorem r0009S1536N1172 : Budget r0009Packed 9 r0009Den 1536 1172 1336 := @join r0009Packed 9 r0009Den 1536 768 404 1311 25 r0009Part2 r0009Part3
private theorem r0009S0N2708 : Budget r0009Packed 9 r0009Den 0 2708 3973 := @join r0009Packed 9 r0009Den 0 1536 1172 2637 1336 r0009S0N1536 r0009S1536N1172
theorem r0009 : (∑ j : Row, |coeff 9 j|) ≤ 8/10^11 :=
  close_row 9 (p:=r0009Packed) (d:=r0009Den) (b:=3973) r0009Bits r0009Scale (by decide) r0009S0N2708
#print axioms r0009
end HopfSpec.MixedReport.FrozenRows.RowBatch
