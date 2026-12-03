import Round2uBatch0406P0
import Round2uBatch0406P1
import Round2uBatch0406P2
import Round2uBatch0406P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0406S0N1536 : Budget r0406Packed 406 r0406Den 0 1536 3396 := @join r0406Packed 406 r0406Den 0 768 768 1135 2261 r0406Part0 r0406Part1
private theorem r0406S1536N1172 : Budget r0406Packed 406 r0406Den 1536 1172 2344 := @join r0406Packed 406 r0406Den 1536 768 404 2319 25 r0406Part2 r0406Part3
private theorem r0406S0N2708 : Budget r0406Packed 406 r0406Den 0 2708 5740 := @join r0406Packed 406 r0406Den 0 1536 1172 3396 2344 r0406S0N1536 r0406S1536N1172
theorem r0406 : (∑ j : Row, |coeff 406 j|) ≤ 8/10^11 :=
  close_row 406 (p:=r0406Packed) (d:=r0406Den) (b:=5740) r0406Bits r0406Scale (by decide) r0406S0N2708
#print axioms r0406
end HopfSpec.MixedReport.FrozenRows.RowBatch
