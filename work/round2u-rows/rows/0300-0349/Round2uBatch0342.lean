import Round2uBatch0342P0
import Round2uBatch0342P1
import Round2uBatch0342P2
import Round2uBatch0342P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0342S0N1536 : Budget r0342Packed 342 r0342Den 0 1536 3653 := @join r0342Packed 342 r0342Den 0 768 768 1298 2355 r0342Part0 r0342Part1
private theorem r0342S1536N1172 : Budget r0342Packed 342 r0342Den 1536 1172 2189 := @join r0342Packed 342 r0342Den 1536 768 404 2163 26 r0342Part2 r0342Part3
private theorem r0342S0N2708 : Budget r0342Packed 342 r0342Den 0 2708 5842 := @join r0342Packed 342 r0342Den 0 1536 1172 3653 2189 r0342S0N1536 r0342S1536N1172
theorem r0342 : (∑ j : Row, |coeff 342 j|) ≤ 8/10^11 :=
  close_row 342 (p:=r0342Packed) (d:=r0342Den) (b:=5842) r0342Bits r0342Scale (by decide) r0342S0N2708
#print axioms r0342
end HopfSpec.MixedReport.FrozenRows.RowBatch
