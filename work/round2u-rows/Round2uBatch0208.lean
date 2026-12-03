import Round2uBatch0208P0
import Round2uBatch0208P1
import Round2uBatch0208P2
import Round2uBatch0208P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0208S0N1536 : Budget r0208Packed 208 r0208Den 0 1536 1030 := @join r0208Packed 208 r0208Den 0 768 768 409 621 r0208Part0 r0208Part1
private theorem r0208S1536N1172 : Budget r0208Packed 208 r0208Den 1536 1172 567 := @join r0208Packed 208 r0208Den 1536 768 404 542 25 r0208Part2 r0208Part3
private theorem r0208S0N2708 : Budget r0208Packed 208 r0208Den 0 2708 1597 := @join r0208Packed 208 r0208Den 0 1536 1172 1030 567 r0208S0N1536 r0208S1536N1172
theorem r0208 : (∑ j : Row, |coeff 208 j|) ≤ 8/10^11 :=
  close_row 208 (p:=r0208Packed) (d:=r0208Den) (b:=1597) r0208Bits r0208Scale (by decide) r0208S0N2708
#print axioms r0208
end HopfSpec.MixedReport.FrozenRows.RowBatch
