import Round2uBatch0596P0
import Round2uBatch0596P1
import Round2uBatch0596P2
import Round2uBatch0596P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0596S0N1536 : Budget r0596Packed 596 r0596Den 0 1536 725 := @join r0596Packed 596 r0596Den 0 768 768 164 561 r0596Part0 r0596Part1
private theorem r0596S1536N1172 : Budget r0596Packed 596 r0596Den 1536 1172 593 := @join r0596Packed 596 r0596Den 1536 768 404 568 25 r0596Part2 r0596Part3
private theorem r0596S0N2708 : Budget r0596Packed 596 r0596Den 0 2708 1318 := @join r0596Packed 596 r0596Den 0 1536 1172 725 593 r0596S0N1536 r0596S1536N1172
theorem r0596 : (∑ j : Row, |coeff 596 j|) ≤ 8/10^11 :=
  close_row 596 (p:=r0596Packed) (d:=r0596Den) (b:=1318) r0596Bits r0596Scale (by decide) r0596S0N2708
#print axioms r0596
end HopfSpec.MixedReport.FrozenRows.RowBatch
