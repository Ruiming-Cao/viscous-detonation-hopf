import Round2uBatch0749P0
import Round2uBatch0749P1
import Round2uBatch0749P2
import Round2uBatch0749P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0749S0N1536 : Budget r0749Packed 749 r0749Den 0 1536 1465 := @join r0749Packed 749 r0749Den 0 768 768 97 1368 r0749Part0 r0749Part1
private theorem r0749S1536N1172 : Budget r0749Packed 749 r0749Den 1536 1172 1389 := @join r0749Packed 749 r0749Den 1536 768 404 1364 25 r0749Part2 r0749Part3
private theorem r0749S0N2708 : Budget r0749Packed 749 r0749Den 0 2708 2854 := @join r0749Packed 749 r0749Den 0 1536 1172 1465 1389 r0749S0N1536 r0749S1536N1172
theorem r0749 : (∑ j : Row, |coeff 749 j|) ≤ 8/10^11 :=
  close_row 749 (p:=r0749Packed) (d:=r0749Den) (b:=2854) r0749Bits r0749Scale (by decide) r0749S0N2708
#print axioms r0749
end HopfSpec.MixedReport.FrozenRows.RowBatch
