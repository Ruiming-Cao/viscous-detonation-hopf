import Round2uBatch0558P0
import Round2uBatch0558P1
import Round2uBatch0558P2
import Round2uBatch0558P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0558S0N1536 : Budget r0558Packed 558 r0558Den 0 1536 3125 := @join r0558Packed 558 r0558Den 0 768 768 690 2435 r0558Part0 r0558Part1
private theorem r0558S1536N1172 : Budget r0558Packed 558 r0558Den 1536 1172 2515 := @join r0558Packed 558 r0558Den 1536 768 404 2490 25 r0558Part2 r0558Part3
private theorem r0558S0N2708 : Budget r0558Packed 558 r0558Den 0 2708 5640 := @join r0558Packed 558 r0558Den 0 1536 1172 3125 2515 r0558S0N1536 r0558S1536N1172
theorem r0558 : (∑ j : Row, |coeff 558 j|) ≤ 8/10^11 :=
  close_row 558 (p:=r0558Packed) (d:=r0558Den) (b:=5640) r0558Bits r0558Scale (by decide) r0558S0N2708
#print axioms r0558
end HopfSpec.MixedReport.FrozenRows.RowBatch
