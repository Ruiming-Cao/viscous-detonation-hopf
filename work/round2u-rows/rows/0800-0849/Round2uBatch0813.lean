import Round2uBatch0813P0
import Round2uBatch0813P1
import Round2uBatch0813P2
import Round2uBatch0813P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0813S0N1536 : Budget r0813Packed 813 r0813Den 0 1536 1309 := @join r0813Packed 813 r0813Den 0 768 768 48 1261 r0813Part0 r0813Part1
private theorem r0813S1536N1172 : Budget r0813Packed 813 r0813Den 1536 1172 1445 := @join r0813Packed 813 r0813Den 1536 768 404 1420 25 r0813Part2 r0813Part3
private theorem r0813S0N2708 : Budget r0813Packed 813 r0813Den 0 2708 2754 := @join r0813Packed 813 r0813Den 0 1536 1172 1309 1445 r0813S0N1536 r0813S1536N1172
theorem r0813 : (∑ j : Row, |coeff 813 j|) ≤ 8/10^11 :=
  close_row 813 (p:=r0813Packed) (d:=r0813Den) (b:=2754) r0813Bits r0813Scale (by decide) r0813S0N2708
#print axioms r0813
end HopfSpec.MixedReport.FrozenRows.RowBatch
