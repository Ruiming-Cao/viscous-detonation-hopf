import Round2uBatch0616P0
import Round2uBatch0616P1
import Round2uBatch0616P2
import Round2uBatch0616P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0616S0N1536 : Budget r0616Packed 616 r0616Den 0 1536 738 := @join r0616Packed 616 r0616Den 0 768 768 153 585 r0616Part0 r0616Part1
private theorem r0616S1536N1172 : Budget r0616Packed 616 r0616Den 1536 1172 628 := @join r0616Packed 616 r0616Den 1536 768 404 603 25 r0616Part2 r0616Part3
private theorem r0616S0N2708 : Budget r0616Packed 616 r0616Den 0 2708 1366 := @join r0616Packed 616 r0616Den 0 1536 1172 738 628 r0616S0N1536 r0616S1536N1172
theorem r0616 : (∑ j : Row, |coeff 616 j|) ≤ 8/10^11 :=
  close_row 616 (p:=r0616Packed) (d:=r0616Den) (b:=1366) r0616Bits r0616Scale (by decide) r0616S0N2708
#print axioms r0616
end HopfSpec.MixedReport.FrozenRows.RowBatch
