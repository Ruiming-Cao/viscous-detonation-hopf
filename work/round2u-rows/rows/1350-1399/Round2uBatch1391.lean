import Round2uBatch1391P0
import Round2uBatch1391P1
import Round2uBatch1391P2
import Round2uBatch1391P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1391S0N1536 : Budget r1391Packed 1391 r1391Den 0 1536 256 := @join r1391Packed 1391 r1391Den 0 768 768 48 208 r1391Part0 r1391Part1
private theorem r1391S1536N1172 : Budget r1391Packed 1391 r1391Den 1536 1172 804 := @join r1391Packed 1391 r1391Den 1536 768 404 779 25 r1391Part2 r1391Part3
private theorem r1391S0N2708 : Budget r1391Packed 1391 r1391Den 0 2708 1060 := @join r1391Packed 1391 r1391Den 0 1536 1172 256 804 r1391S0N1536 r1391S1536N1172
theorem r1391 : (∑ j : Row, |coeff 1391 j|) ≤ 8/10^11 :=
  close_row 1391 (p:=r1391Packed) (d:=r1391Den) (b:=1060) r1391Bits r1391Scale (by decide) r1391S0N2708
#print axioms r1391
end HopfSpec.MixedReport.FrozenRows.RowBatch
