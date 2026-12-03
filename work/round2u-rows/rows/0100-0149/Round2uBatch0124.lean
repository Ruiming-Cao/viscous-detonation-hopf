import Round2uBatch0124P0
import Round2uBatch0124P1
import Round2uBatch0124P2
import Round2uBatch0124P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0124S0N1536 : Budget r0124Packed 124 r0124Den 0 1536 1042 := @join r0124Packed 124 r0124Den 0 768 768 465 577 r0124Part0 r0124Part1
private theorem r0124S1536N1172 : Budget r0124Packed 124 r0124Den 1536 1172 635 := @join r0124Packed 124 r0124Den 1536 768 404 610 25 r0124Part2 r0124Part3
private theorem r0124S0N2708 : Budget r0124Packed 124 r0124Den 0 2708 1677 := @join r0124Packed 124 r0124Den 0 1536 1172 1042 635 r0124S0N1536 r0124S1536N1172
theorem r0124 : (∑ j : Row, |coeff 124 j|) ≤ 8/10^11 :=
  close_row 124 (p:=r0124Packed) (d:=r0124Den) (b:=1677) r0124Bits r0124Scale (by decide) r0124S0N2708
#print axioms r0124
end HopfSpec.MixedReport.FrozenRows.RowBatch
