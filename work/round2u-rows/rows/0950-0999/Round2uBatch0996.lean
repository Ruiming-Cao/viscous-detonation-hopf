import Round2uBatch0996P0
import Round2uBatch0996P1
import Round2uBatch0996P2
import Round2uBatch0996P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0996S0N1536 : Budget r0996Packed 996 r0996Den 0 1536 497 := @join r0996Packed 996 r0996Den 0 768 768 48 449 r0996Part0 r0996Part1
private theorem r0996S1536N1172 : Budget r0996Packed 996 r0996Den 1536 1172 637 := @join r0996Packed 996 r0996Den 1536 768 404 612 25 r0996Part2 r0996Part3
private theorem r0996S0N2708 : Budget r0996Packed 996 r0996Den 0 2708 1134 := @join r0996Packed 996 r0996Den 0 1536 1172 497 637 r0996S0N1536 r0996S1536N1172
theorem r0996 : (∑ j : Row, |coeff 996 j|) ≤ 8/10^11 :=
  close_row 996 (p:=r0996Packed) (d:=r0996Den) (b:=1134) r0996Bits r0996Scale (by decide) r0996S0N2708
#print axioms r0996
end HopfSpec.MixedReport.FrozenRows.RowBatch
