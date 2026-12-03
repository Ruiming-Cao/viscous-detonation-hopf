import Round2uBatch0375P0
import Round2uBatch0375P1
import Round2uBatch0375P2
import Round2uBatch0375P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0375S0N1536 : Budget r0375Packed 375 r0375Den 0 1536 1164 := @join r0375Packed 375 r0375Den 0 768 768 441 723 r0375Part0 r0375Part1
private theorem r0375S1536N1172 : Budget r0375Packed 375 r0375Den 1536 1172 785 := @join r0375Packed 375 r0375Den 1536 768 404 760 25 r0375Part2 r0375Part3
private theorem r0375S0N2708 : Budget r0375Packed 375 r0375Den 0 2708 1949 := @join r0375Packed 375 r0375Den 0 1536 1172 1164 785 r0375S0N1536 r0375S1536N1172
theorem r0375 : (∑ j : Row, |coeff 375 j|) ≤ 8/10^11 :=
  close_row 375 (p:=r0375Packed) (d:=r0375Den) (b:=1949) r0375Bits r0375Scale (by decide) r0375S0N2708
#print axioms r0375
end HopfSpec.MixedReport.FrozenRows.RowBatch
