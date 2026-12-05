import Round2uBatch2391P0
import Round2uBatch2391P1
import Round2uBatch2391P2
import Round2uBatch2391P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2391S0N1536 : Budget r2391Packed 2391 r2391Den 0 1536 96 := @join r2391Packed 2391 r2391Den 0 768 768 48 48 r2391Part0 r2391Part1
private theorem r2391S1536N1172 : Budget r2391Packed 2391 r2391Den 1536 1172 606 := @join r2391Packed 2391 r2391Den 1536 768 404 48 558 r2391Part2 r2391Part3
private theorem r2391S0N2708 : Budget r2391Packed 2391 r2391Den 0 2708 702 := @join r2391Packed 2391 r2391Den 0 1536 1172 96 606 r2391S0N1536 r2391S1536N1172
theorem r2391 : (∑ j : Row, |coeff 2391 j|) ≤ 8/10^11 :=
  close_row 2391 (p:=r2391Packed) (d:=r2391Den) (b:=702) r2391Bits r2391Scale (by decide) r2391S0N2708
#print axioms r2391
end HopfSpec.MixedReport.FrozenRows.RowBatch
