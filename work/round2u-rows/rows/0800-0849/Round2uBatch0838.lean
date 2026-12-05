import Round2uBatch0838P0
import Round2uBatch0838P1
import Round2uBatch0838P2
import Round2uBatch0838P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0838S0N1536 : Budget r0838Packed 838 r0838Den 0 1536 2320 := @join r0838Packed 838 r0838Den 0 768 768 48 2272 r0838Part0 r0838Part1
private theorem r0838S1536N1172 : Budget r0838Packed 838 r0838Den 1536 1172 2236 := @join r0838Packed 838 r0838Den 1536 768 404 2211 25 r0838Part2 r0838Part3
private theorem r0838S0N2708 : Budget r0838Packed 838 r0838Den 0 2708 4556 := @join r0838Packed 838 r0838Den 0 1536 1172 2320 2236 r0838S0N1536 r0838S1536N1172
theorem r0838 : (∑ j : Row, |coeff 838 j|) ≤ 8/10^11 :=
  close_row 838 (p:=r0838Packed) (d:=r0838Den) (b:=4556) r0838Bits r0838Scale (by decide) r0838S0N2708
#print axioms r0838
end HopfSpec.MixedReport.FrozenRows.RowBatch
