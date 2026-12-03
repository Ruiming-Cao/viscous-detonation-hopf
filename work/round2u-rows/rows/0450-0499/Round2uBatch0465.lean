import Round2uBatch0465P0
import Round2uBatch0465P1
import Round2uBatch0465P2
import Round2uBatch0465P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0465S0N1536 : Budget r0465Packed 465 r0465Den 0 1536 1877 := @join r0465Packed 465 r0465Den 0 768 768 555 1322 r0465Part0 r0465Part1
private theorem r0465S1536N1172 : Budget r0465Packed 465 r0465Den 1536 1172 1343 := @join r0465Packed 465 r0465Den 1536 768 404 1318 25 r0465Part2 r0465Part3
private theorem r0465S0N2708 : Budget r0465Packed 465 r0465Den 0 2708 3220 := @join r0465Packed 465 r0465Den 0 1536 1172 1877 1343 r0465S0N1536 r0465S1536N1172
theorem r0465 : (∑ j : Row, |coeff 465 j|) ≤ 8/10^11 :=
  close_row 465 (p:=r0465Packed) (d:=r0465Den) (b:=3220) r0465Bits r0465Scale (by decide) r0465S0N2708
#print axioms r0465
end HopfSpec.MixedReport.FrozenRows.RowBatch
