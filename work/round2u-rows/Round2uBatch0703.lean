import Round2uBatch0703P0
import Round2uBatch0703P1
import Round2uBatch0703P2
import Round2uBatch0703P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0703S0N1536 : Budget r0703Packed 703 r0703Den 0 1536 951 := @join r0703Packed 703 r0703Den 0 768 768 158 793 r0703Part0 r0703Part1
private theorem r0703S1536N1172 : Budget r0703Packed 703 r0703Den 1536 1172 761 := @join r0703Packed 703 r0703Den 1536 768 404 736 25 r0703Part2 r0703Part3
private theorem r0703S0N2708 : Budget r0703Packed 703 r0703Den 0 2708 1712 := @join r0703Packed 703 r0703Den 0 1536 1172 951 761 r0703S0N1536 r0703S1536N1172
theorem r0703 : (∑ j : Row, |coeff 703 j|) ≤ 8/10^11 :=
  close_row 703 (p:=r0703Packed) (d:=r0703Den) (b:=1712) r0703Bits r0703Scale (by decide) r0703S0N2708
#print axioms r0703
end HopfSpec.MixedReport.FrozenRows.RowBatch
