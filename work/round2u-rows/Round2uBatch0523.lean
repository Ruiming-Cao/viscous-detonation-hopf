import Round2uBatch0523P0
import Round2uBatch0523P1
import Round2uBatch0523P2
import Round2uBatch0523P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0523S0N1536 : Budget r0523Packed 523 r0523Den 0 1536 1096 := @join r0523Packed 523 r0523Den 0 768 768 315 781 r0523Part0 r0523Part1
private theorem r0523S1536N1172 : Budget r0523Packed 523 r0523Den 1536 1172 746 := @join r0523Packed 523 r0523Den 1536 768 404 721 25 r0523Part2 r0523Part3
private theorem r0523S0N2708 : Budget r0523Packed 523 r0523Den 0 2708 1842 := @join r0523Packed 523 r0523Den 0 1536 1172 1096 746 r0523S0N1536 r0523S1536N1172
theorem r0523 : (∑ j : Row, |coeff 523 j|) ≤ 8/10^11 :=
  close_row 523 (p:=r0523Packed) (d:=r0523Den) (b:=1842) r0523Bits r0523Scale (by decide) r0523S0N2708
#print axioms r0523
end HopfSpec.MixedReport.FrozenRows.RowBatch
