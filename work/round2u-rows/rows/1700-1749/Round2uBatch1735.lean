import Round2uBatch1735P0
import Round2uBatch1735P1
import Round2uBatch1735P2
import Round2uBatch1735P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1735S0N1536 : Budget r1735Packed 1735 r1735Den 0 1536 96 := @join r1735Packed 1735 r1735Den 0 768 768 48 48 r1735Part0 r1735Part1
private theorem r1735S1536N1172 : Budget r1735Packed 1735 r1735Den 1536 1172 658 := @join r1735Packed 1735 r1735Den 1536 768 404 633 25 r1735Part2 r1735Part3
private theorem r1735S0N2708 : Budget r1735Packed 1735 r1735Den 0 2708 754 := @join r1735Packed 1735 r1735Den 0 1536 1172 96 658 r1735S0N1536 r1735S1536N1172
theorem r1735 : (∑ j : Row, |coeff 1735 j|) ≤ 8/10^11 :=
  close_row 1735 (p:=r1735Packed) (d:=r1735Den) (b:=754) r1735Bits r1735Scale (by decide) r1735S0N2708
#print axioms r1735
end HopfSpec.MixedReport.FrozenRows.RowBatch
