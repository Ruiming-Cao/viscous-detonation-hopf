import Round2uBatch0844P0
import Round2uBatch0844P1
import Round2uBatch0844P2
import Round2uBatch0844P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0844S0N1536 : Budget r0844Packed 844 r0844Den 0 1536 557 := @join r0844Packed 844 r0844Den 0 768 768 48 509 r0844Part0 r0844Part1
private theorem r0844S1536N1172 : Budget r0844Packed 844 r0844Den 1536 1172 604 := @join r0844Packed 844 r0844Den 1536 768 404 579 25 r0844Part2 r0844Part3
private theorem r0844S0N2708 : Budget r0844Packed 844 r0844Den 0 2708 1161 := @join r0844Packed 844 r0844Den 0 1536 1172 557 604 r0844S0N1536 r0844S1536N1172
theorem r0844 : (∑ j : Row, |coeff 844 j|) ≤ 8/10^11 :=
  close_row 844 (p:=r0844Packed) (d:=r0844Den) (b:=1161) r0844Bits r0844Scale (by decide) r0844S0N2708
#print axioms r0844
end HopfSpec.MixedReport.FrozenRows.RowBatch
