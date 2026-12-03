import Round2uBatch0483P0
import Round2uBatch0483P1
import Round2uBatch0483P2
import Round2uBatch0483P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0483S0N1536 : Budget r0483Packed 483 r0483Den 0 1536 1093 := @join r0483Packed 483 r0483Den 0 768 768 353 740 r0483Part0 r0483Part1
private theorem r0483S1536N1172 : Budget r0483Packed 483 r0483Den 1536 1172 770 := @join r0483Packed 483 r0483Den 1536 768 404 745 25 r0483Part2 r0483Part3
private theorem r0483S0N2708 : Budget r0483Packed 483 r0483Den 0 2708 1863 := @join r0483Packed 483 r0483Den 0 1536 1172 1093 770 r0483S0N1536 r0483S1536N1172
theorem r0483 : (∑ j : Row, |coeff 483 j|) ≤ 8/10^11 :=
  close_row 483 (p:=r0483Packed) (d:=r0483Den) (b:=1863) r0483Bits r0483Scale (by decide) r0483S0N2708
#print axioms r0483
end HopfSpec.MixedReport.FrozenRows.RowBatch
