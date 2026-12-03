import Round2uBatch0636P0
import Round2uBatch0636P1
import Round2uBatch0636P2
import Round2uBatch0636P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0636S0N1536 : Budget r0636Packed 636 r0636Den 0 1536 698 := @join r0636Packed 636 r0636Den 0 768 768 137 561 r0636Part0 r0636Part1
private theorem r0636S1536N1172 : Budget r0636Packed 636 r0636Den 1536 1172 544 := @join r0636Packed 636 r0636Den 1536 768 404 519 25 r0636Part2 r0636Part3
private theorem r0636S0N2708 : Budget r0636Packed 636 r0636Den 0 2708 1242 := @join r0636Packed 636 r0636Den 0 1536 1172 698 544 r0636S0N1536 r0636S1536N1172
theorem r0636 : (∑ j : Row, |coeff 636 j|) ≤ 8/10^11 :=
  close_row 636 (p:=r0636Packed) (d:=r0636Den) (b:=1242) r0636Bits r0636Scale (by decide) r0636S0N2708
#print axioms r0636
end HopfSpec.MixedReport.FrozenRows.RowBatch
