import Round2uBatch0330P0
import Round2uBatch0330P1
import Round2uBatch0330P2
import Round2uBatch0330P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0330S0N1536 : Budget r0330Packed 330 r0330Den 0 1536 3648 := @join r0330Packed 330 r0330Den 0 768 768 1333 2315 r0330Part0 r0330Part1
private theorem r0330S1536N1172 : Budget r0330Packed 330 r0330Den 1536 1172 2275 := @join r0330Packed 330 r0330Den 1536 768 404 2250 25 r0330Part2 r0330Part3
private theorem r0330S0N2708 : Budget r0330Packed 330 r0330Den 0 2708 5923 := @join r0330Packed 330 r0330Den 0 1536 1172 3648 2275 r0330S0N1536 r0330S1536N1172
theorem r0330 : (∑ j : Row, |coeff 330 j|) ≤ 8/10^11 :=
  close_row 330 (p:=r0330Packed) (d:=r0330Den) (b:=5923) r0330Bits r0330Scale (by decide) r0330S0N2708
#print axioms r0330
end HopfSpec.MixedReport.FrozenRows.RowBatch
