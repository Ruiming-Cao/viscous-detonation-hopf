import Round2uBatch0783P0
import Round2uBatch0783P1
import Round2uBatch0783P2
import Round2uBatch0783P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0783S0N1536 : Budget r0783Packed 783 r0783Den 0 1536 865 := @join r0783Packed 783 r0783Den 0 768 768 52 813 r0783Part0 r0783Part1
private theorem r0783S1536N1172 : Budget r0783Packed 783 r0783Den 1536 1172 810 := @join r0783Packed 783 r0783Den 1536 768 404 785 25 r0783Part2 r0783Part3
private theorem r0783S0N2708 : Budget r0783Packed 783 r0783Den 0 2708 1675 := @join r0783Packed 783 r0783Den 0 1536 1172 865 810 r0783S0N1536 r0783S1536N1172
theorem r0783 : (∑ j : Row, |coeff 783 j|) ≤ 8/10^11 :=
  close_row 783 (p:=r0783Packed) (d:=r0783Den) (b:=1675) r0783Bits r0783Scale (by decide) r0783S0N2708
#print axioms r0783
end HopfSpec.MixedReport.FrozenRows.RowBatch
