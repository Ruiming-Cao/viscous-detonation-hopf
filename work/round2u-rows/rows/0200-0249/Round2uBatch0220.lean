import Round2uBatch0220P0
import Round2uBatch0220P1
import Round2uBatch0220P2
import Round2uBatch0220P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0220S0N1536 : Budget r0220Packed 220 r0220Den 0 1536 990 := @join r0220Packed 220 r0220Den 0 768 768 404 586 r0220Part0 r0220Part1
private theorem r0220S1536N1172 : Budget r0220Packed 220 r0220Den 1536 1172 627 := @join r0220Packed 220 r0220Den 1536 768 404 602 25 r0220Part2 r0220Part3
private theorem r0220S0N2708 : Budget r0220Packed 220 r0220Den 0 2708 1617 := @join r0220Packed 220 r0220Den 0 1536 1172 990 627 r0220S0N1536 r0220S1536N1172
theorem r0220 : (∑ j : Row, |coeff 220 j|) ≤ 8/10^11 :=
  close_row 220 (p:=r0220Packed) (d:=r0220Den) (b:=1617) r0220Bits r0220Scale (by decide) r0220S0N2708
#print axioms r0220
end HopfSpec.MixedReport.FrozenRows.RowBatch
