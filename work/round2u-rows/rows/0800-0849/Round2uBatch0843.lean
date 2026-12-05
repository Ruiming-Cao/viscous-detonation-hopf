import Round2uBatch0843P0
import Round2uBatch0843P1
import Round2uBatch0843P2
import Round2uBatch0843P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0843S0N1536 : Budget r0843Packed 843 r0843Den 0 1536 798 := @join r0843Packed 843 r0843Den 0 768 768 48 750 r0843Part0 r0843Part1
private theorem r0843S1536N1172 : Budget r0843Packed 843 r0843Den 1536 1172 808 := @join r0843Packed 843 r0843Den 1536 768 404 783 25 r0843Part2 r0843Part3
private theorem r0843S0N2708 : Budget r0843Packed 843 r0843Den 0 2708 1606 := @join r0843Packed 843 r0843Den 0 1536 1172 798 808 r0843S0N1536 r0843S1536N1172
theorem r0843 : (∑ j : Row, |coeff 843 j|) ≤ 8/10^11 :=
  close_row 843 (p:=r0843Packed) (d:=r0843Den) (b:=1606) r0843Bits r0843Scale (by decide) r0843S0N2708
#print axioms r0843
end HopfSpec.MixedReport.FrozenRows.RowBatch
