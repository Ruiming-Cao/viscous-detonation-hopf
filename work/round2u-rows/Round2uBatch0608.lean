import Round2uBatch0608P0
import Round2uBatch0608P1
import Round2uBatch0608P2
import Round2uBatch0608P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0608S0N1536 : Budget r0608Packed 608 r0608Den 0 1536 769 := @join r0608Packed 608 r0608Den 0 768 768 158 611 r0608Part0 r0608Part1
private theorem r0608S1536N1172 : Budget r0608Packed 608 r0608Den 1536 1172 589 := @join r0608Packed 608 r0608Den 1536 768 404 564 25 r0608Part2 r0608Part3
private theorem r0608S0N2708 : Budget r0608Packed 608 r0608Den 0 2708 1358 := @join r0608Packed 608 r0608Den 0 1536 1172 769 589 r0608S0N1536 r0608S1536N1172
theorem r0608 : (∑ j : Row, |coeff 608 j|) ≤ 8/10^11 :=
  close_row 608 (p:=r0608Packed) (d:=r0608Den) (b:=1358) r0608Bits r0608Scale (by decide) r0608S0N2708
#print axioms r0608
end HopfSpec.MixedReport.FrozenRows.RowBatch
