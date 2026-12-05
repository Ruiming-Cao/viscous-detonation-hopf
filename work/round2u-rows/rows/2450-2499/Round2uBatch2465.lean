import Round2uBatch2465P0
import Round2uBatch2465P1
import Round2uBatch2465P2
import Round2uBatch2465P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2465S0N1536 : Budget r2465Packed 2465 r2465Den 0 1536 96 := @join r2465Packed 2465 r2465Den 0 768 768 48 48 r2465Part0 r2465Part1
private theorem r2465S1536N1172 : Budget r2465Packed 2465 r2465Den 1536 1172 3222 := @join r2465Packed 2465 r2465Den 1536 768 404 48 3174 r2465Part2 r2465Part3
private theorem r2465S0N2708 : Budget r2465Packed 2465 r2465Den 0 2708 3318 := @join r2465Packed 2465 r2465Den 0 1536 1172 96 3222 r2465S0N1536 r2465S1536N1172
theorem r2465 : (∑ j : Row, |coeff 2465 j|) ≤ 8/10^11 :=
  close_row 2465 (p:=r2465Packed) (d:=r2465Den) (b:=3318) r2465Bits r2465Scale (by decide) r2465S0N2708
#print axioms r2465
end HopfSpec.MixedReport.FrozenRows.RowBatch
