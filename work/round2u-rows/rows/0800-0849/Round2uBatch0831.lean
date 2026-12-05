import Round2uBatch0831P0
import Round2uBatch0831P1
import Round2uBatch0831P2
import Round2uBatch0831P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0831S0N1536 : Budget r0831Packed 831 r0831Den 0 1536 841 := @join r0831Packed 831 r0831Den 0 768 768 48 793 r0831Part0 r0831Part1
private theorem r0831S1536N1172 : Budget r0831Packed 831 r0831Den 1536 1172 826 := @join r0831Packed 831 r0831Den 1536 768 404 801 25 r0831Part2 r0831Part3
private theorem r0831S0N2708 : Budget r0831Packed 831 r0831Den 0 2708 1667 := @join r0831Packed 831 r0831Den 0 1536 1172 841 826 r0831S0N1536 r0831S1536N1172
theorem r0831 : (∑ j : Row, |coeff 831 j|) ≤ 8/10^11 :=
  close_row 831 (p:=r0831Packed) (d:=r0831Den) (b:=1667) r0831Bits r0831Scale (by decide) r0831S0N2708
#print axioms r0831
end HopfSpec.MixedReport.FrozenRows.RowBatch
