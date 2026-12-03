import Round2uBatch0079P0
import Round2uBatch0079P1
import Round2uBatch0079P2
import Round2uBatch0079P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0079S0N1536 : Budget r0079Packed 79 r0079Den 0 1536 1450 := @join r0079Packed 79 r0079Den 0 768 768 696 754 r0079Part0 r0079Part1
private theorem r0079S1536N1172 : Budget r0079Packed 79 r0079Den 1536 1172 810 := @join r0079Packed 79 r0079Den 1536 768 404 785 25 r0079Part2 r0079Part3
private theorem r0079S0N2708 : Budget r0079Packed 79 r0079Den 0 2708 2260 := @join r0079Packed 79 r0079Den 0 1536 1172 1450 810 r0079S0N1536 r0079S1536N1172
theorem r0079 : (∑ j : Row, |coeff 79 j|) ≤ 8/10^11 :=
  close_row 79 (p:=r0079Packed) (d:=r0079Den) (b:=2260) r0079Bits r0079Scale (by decide) r0079S0N2708
#print axioms r0079
end HopfSpec.MixedReport.FrozenRows.RowBatch
