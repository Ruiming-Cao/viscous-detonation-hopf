import Round2uBatch0391P0
import Round2uBatch0391P1
import Round2uBatch0391P2
import Round2uBatch0391P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0391S0N1536 : Budget r0391Packed 391 r0391Den 0 1536 1201 := @join r0391Packed 391 r0391Den 0 768 768 429 772 r0391Part0 r0391Part1
private theorem r0391S1536N1172 : Budget r0391Packed 391 r0391Den 1536 1172 814 := @join r0391Packed 391 r0391Den 1536 768 404 789 25 r0391Part2 r0391Part3
private theorem r0391S0N2708 : Budget r0391Packed 391 r0391Den 0 2708 2015 := @join r0391Packed 391 r0391Den 0 1536 1172 1201 814 r0391S0N1536 r0391S1536N1172
theorem r0391 : (∑ j : Row, |coeff 391 j|) ≤ 8/10^11 :=
  close_row 391 (p:=r0391Packed) (d:=r0391Den) (b:=2015) r0391Bits r0391Scale (by decide) r0391S0N2708
#print axioms r0391
end HopfSpec.MixedReport.FrozenRows.RowBatch
