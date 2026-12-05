import Round2uBatch1465P0
import Round2uBatch1465P1
import Round2uBatch1465P2
import Round2uBatch1465P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1465S0N1536 : Budget r1465Packed 1465 r1465Den 0 1536 210 := @join r1465Packed 1465 r1465Den 0 768 768 48 162 r1465Part0 r1465Part1
private theorem r1465S1536N1172 : Budget r1465Packed 1465 r1465Den 1536 1172 1402 := @join r1465Packed 1465 r1465Den 1536 768 404 1377 25 r1465Part2 r1465Part3
private theorem r1465S0N2708 : Budget r1465Packed 1465 r1465Den 0 2708 1612 := @join r1465Packed 1465 r1465Den 0 1536 1172 210 1402 r1465S0N1536 r1465S1536N1172
theorem r1465 : (∑ j : Row, |coeff 1465 j|) ≤ 8/10^11 :=
  close_row 1465 (p:=r1465Packed) (d:=r1465Den) (b:=1612) r1465Bits r1465Scale (by decide) r1465S0N2708
#print axioms r1465
end HopfSpec.MixedReport.FrozenRows.RowBatch
