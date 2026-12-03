import Round2uBatch0387P0
import Round2uBatch0387P1
import Round2uBatch0387P2
import Round2uBatch0387P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0387S0N1536 : Budget r0387Packed 387 r0387Den 0 1536 1242 := @join r0387Packed 387 r0387Den 0 768 768 432 810 r0387Part0 r0387Part1
private theorem r0387S1536N1172 : Budget r0387Packed 387 r0387Den 1536 1172 808 := @join r0387Packed 387 r0387Den 1536 768 404 783 25 r0387Part2 r0387Part3
private theorem r0387S0N2708 : Budget r0387Packed 387 r0387Den 0 2708 2050 := @join r0387Packed 387 r0387Den 0 1536 1172 1242 808 r0387S0N1536 r0387S1536N1172
theorem r0387 : (∑ j : Row, |coeff 387 j|) ≤ 8/10^11 :=
  close_row 387 (p:=r0387Packed) (d:=r0387Den) (b:=2050) r0387Bits r0387Scale (by decide) r0387S0N2708
#print axioms r0387
end HopfSpec.MixedReport.FrozenRows.RowBatch
