import Round2uBatch0687P0
import Round2uBatch0687P1
import Round2uBatch0687P2
import Round2uBatch0687P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0687S0N1536 : Budget r0687Packed 687 r0687Den 0 1536 904 := @join r0687Packed 687 r0687Den 0 768 768 163 741 r0687Part0 r0687Part1
private theorem r0687S1536N1172 : Budget r0687Packed 687 r0687Den 1536 1172 739 := @join r0687Packed 687 r0687Den 1536 768 404 714 25 r0687Part2 r0687Part3
private theorem r0687S0N2708 : Budget r0687Packed 687 r0687Den 0 2708 1643 := @join r0687Packed 687 r0687Den 0 1536 1172 904 739 r0687S0N1536 r0687S1536N1172
theorem r0687 : (∑ j : Row, |coeff 687 j|) ≤ 8/10^11 :=
  close_row 687 (p:=r0687Packed) (d:=r0687Den) (b:=1643) r0687Bits r0687Scale (by decide) r0687S0N2708
#print axioms r0687
end HopfSpec.MixedReport.FrozenRows.RowBatch
