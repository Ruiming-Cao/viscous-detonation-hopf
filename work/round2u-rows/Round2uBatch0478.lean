import Round2uBatch0478P0
import Round2uBatch0478P1
import Round2uBatch0478P2
import Round2uBatch0478P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0478S0N1536 : Budget r0478Packed 478 r0478Den 0 1536 3233 := @join r0478Packed 478 r0478Den 0 768 768 921 2312 r0478Part0 r0478Part1
private theorem r0478S1536N1172 : Budget r0478Packed 478 r0478Den 1536 1172 2263 := @join r0478Packed 478 r0478Den 1536 768 404 2238 25 r0478Part2 r0478Part3
private theorem r0478S0N2708 : Budget r0478Packed 478 r0478Den 0 2708 5496 := @join r0478Packed 478 r0478Den 0 1536 1172 3233 2263 r0478S0N1536 r0478S1536N1172
theorem r0478 : (∑ j : Row, |coeff 478 j|) ≤ 8/10^11 :=
  close_row 478 (p:=r0478Packed) (d:=r0478Den) (b:=5496) r0478Bits r0478Scale (by decide) r0478S0N2708
#print axioms r0478
end HopfSpec.MixedReport.FrozenRows.RowBatch
