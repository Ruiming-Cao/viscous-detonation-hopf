import Round2uBatch0828P0
import Round2uBatch0828P1
import Round2uBatch0828P2
import Round2uBatch0828P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0828S0N1536 : Budget r0828Packed 828 r0828Den 0 1536 553 := @join r0828Packed 828 r0828Den 0 768 768 48 505 r0828Part0 r0828Part1
private theorem r0828S1536N1172 : Budget r0828Packed 828 r0828Den 1536 1172 625 := @join r0828Packed 828 r0828Den 1536 768 404 600 25 r0828Part2 r0828Part3
private theorem r0828S0N2708 : Budget r0828Packed 828 r0828Den 0 2708 1178 := @join r0828Packed 828 r0828Den 0 1536 1172 553 625 r0828S0N1536 r0828S1536N1172
theorem r0828 : (∑ j : Row, |coeff 828 j|) ≤ 8/10^11 :=
  close_row 828 (p:=r0828Packed) (d:=r0828Den) (b:=1178) r0828Bits r0828Scale (by decide) r0828S0N2708
#print axioms r0828
end HopfSpec.MixedReport.FrozenRows.RowBatch
