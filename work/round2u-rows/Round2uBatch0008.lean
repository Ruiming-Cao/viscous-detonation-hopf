import Round2uBatch0008P0
import Round2uBatch0008P1
import Round2uBatch0008P2
import Round2uBatch0008P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0008S0N1536 : Budget r0008Packed 8 r0008Den 0 1536 1138 := @join r0008Packed 8 r0008Den 0 768 768 537 601 r0008Part0 r0008Part1
private theorem r0008S1536N1172 : Budget r0008Packed 8 r0008Den 1536 1172 605 := @join r0008Packed 8 r0008Den 1536 768 404 580 25 r0008Part2 r0008Part3
private theorem r0008S0N2708 : Budget r0008Packed 8 r0008Den 0 2708 1743 := @join r0008Packed 8 r0008Den 0 1536 1172 1138 605 r0008S0N1536 r0008S1536N1172
theorem r0008 : (∑ j : Row, |coeff 8 j|) ≤ 8/10^11 :=
  close_row 8 (p:=r0008Packed) (d:=r0008Den) (b:=1743) r0008Bits r0008Scale (by decide) r0008S0N2708
#print axioms r0008
end HopfSpec.MixedReport.FrozenRows.RowBatch
