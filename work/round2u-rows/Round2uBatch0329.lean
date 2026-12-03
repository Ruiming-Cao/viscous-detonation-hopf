import Round2uBatch0329P0
import Round2uBatch0329P1
import Round2uBatch0329P2
import Round2uBatch0329P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0329S0N1536 : Budget r0329Packed 329 r0329Den 0 1536 2000 := @join r0329Packed 329 r0329Den 0 768 768 755 1245 r0329Part0 r0329Part1
private theorem r0329S1536N1172 : Budget r0329Packed 329 r0329Den 1536 1172 1454 := @join r0329Packed 329 r0329Den 1536 768 404 1429 25 r0329Part2 r0329Part3
private theorem r0329S0N2708 : Budget r0329Packed 329 r0329Den 0 2708 3454 := @join r0329Packed 329 r0329Den 0 1536 1172 2000 1454 r0329S0N1536 r0329S1536N1172
theorem r0329 : (∑ j : Row, |coeff 329 j|) ≤ 8/10^11 :=
  close_row 329 (p:=r0329Packed) (d:=r0329Den) (b:=3454) r0329Bits r0329Scale (by decide) r0329S0N2708
#print axioms r0329
end HopfSpec.MixedReport.FrozenRows.RowBatch
