import Round2uBatch0324P0
import Round2uBatch0324P1
import Round2uBatch0324P2
import Round2uBatch0324P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0324S0N1536 : Budget r0324Packed 324 r0324Den 0 1536 916 := @join r0324Packed 324 r0324Den 0 768 768 340 576 r0324Part0 r0324Part1
private theorem r0324S1536N1172 : Budget r0324Packed 324 r0324Den 1536 1172 613 := @join r0324Packed 324 r0324Den 1536 768 404 588 25 r0324Part2 r0324Part3
private theorem r0324S0N2708 : Budget r0324Packed 324 r0324Den 0 2708 1529 := @join r0324Packed 324 r0324Den 0 1536 1172 916 613 r0324S0N1536 r0324S1536N1172
theorem r0324 : (∑ j : Row, |coeff 324 j|) ≤ 8/10^11 :=
  close_row 324 (p:=r0324Packed) (d:=r0324Den) (b:=1529) r0324Bits r0324Scale (by decide) r0324S0N2708
#print axioms r0324
end HopfSpec.MixedReport.FrozenRows.RowBatch
