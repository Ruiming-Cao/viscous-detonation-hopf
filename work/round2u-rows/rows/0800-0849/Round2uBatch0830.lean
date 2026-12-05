import Round2uBatch0830P0
import Round2uBatch0830P1
import Round2uBatch0830P2
import Round2uBatch0830P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0830S0N1536 : Budget r0830Packed 830 r0830Den 0 1536 2277 := @join r0830Packed 830 r0830Den 0 768 768 48 2229 r0830Part0 r0830Part1
private theorem r0830S1536N1172 : Budget r0830Packed 830 r0830Den 1536 1172 2379 := @join r0830Packed 830 r0830Den 1536 768 404 2354 25 r0830Part2 r0830Part3
private theorem r0830S0N2708 : Budget r0830Packed 830 r0830Den 0 2708 4656 := @join r0830Packed 830 r0830Den 0 1536 1172 2277 2379 r0830S0N1536 r0830S1536N1172
theorem r0830 : (∑ j : Row, |coeff 830 j|) ≤ 8/10^11 :=
  close_row 830 (p:=r0830Packed) (d:=r0830Den) (b:=4656) r0830Bits r0830Scale (by decide) r0830S0N2708
#print axioms r0830
end HopfSpec.MixedReport.FrozenRows.RowBatch
