import Round2uBatch0788P0
import Round2uBatch0788P1
import Round2uBatch0788P2
import Round2uBatch0788P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0788S0N1536 : Budget r0788Packed 788 r0788Den 0 1536 634 := @join r0788Packed 788 r0788Den 0 768 768 48 586 r0788Part0 r0788Part1
private theorem r0788S1536N1172 : Budget r0788Packed 788 r0788Den 1536 1172 627 := @join r0788Packed 788 r0788Den 1536 768 404 602 25 r0788Part2 r0788Part3
private theorem r0788S0N2708 : Budget r0788Packed 788 r0788Den 0 2708 1261 := @join r0788Packed 788 r0788Den 0 1536 1172 634 627 r0788S0N1536 r0788S1536N1172
theorem r0788 : (∑ j : Row, |coeff 788 j|) ≤ 8/10^11 :=
  close_row 788 (p:=r0788Packed) (d:=r0788Den) (b:=1261) r0788Bits r0788Scale (by decide) r0788S0N2708
#print axioms r0788
end HopfSpec.MixedReport.FrozenRows.RowBatch
