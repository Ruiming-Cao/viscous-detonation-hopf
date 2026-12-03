import Round2uBatch0131P0
import Round2uBatch0131P1
import Round2uBatch0131P2
import Round2uBatch0131P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0131S0N1536 : Budget r0131Packed 131 r0131Den 0 1536 1441 := @join r0131Packed 131 r0131Den 0 768 768 656 785 r0131Part0 r0131Part1
private theorem r0131S1536N1172 : Budget r0131Packed 131 r0131Den 1536 1172 832 := @join r0131Packed 131 r0131Den 1536 768 404 807 25 r0131Part2 r0131Part3
private theorem r0131S0N2708 : Budget r0131Packed 131 r0131Den 0 2708 2273 := @join r0131Packed 131 r0131Den 0 1536 1172 1441 832 r0131S0N1536 r0131S1536N1172
theorem r0131 : (∑ j : Row, |coeff 131 j|) ≤ 8/10^11 :=
  close_row 131 (p:=r0131Packed) (d:=r0131Den) (b:=2273) r0131Bits r0131Scale (by decide) r0131S0N2708
#print axioms r0131
end HopfSpec.MixedReport.FrozenRows.RowBatch
