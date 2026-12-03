import Round2uBatch0727P0
import Round2uBatch0727P1
import Round2uBatch0727P2
import Round2uBatch0727P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0727S0N1536 : Budget r0727Packed 727 r0727Den 0 1536 895 := @join r0727Packed 727 r0727Den 0 768 768 127 768 r0727Part0 r0727Part1
private theorem r0727S1536N1172 : Budget r0727Packed 727 r0727Den 1536 1172 785 := @join r0727Packed 727 r0727Den 1536 768 404 760 25 r0727Part2 r0727Part3
private theorem r0727S0N2708 : Budget r0727Packed 727 r0727Den 0 2708 1680 := @join r0727Packed 727 r0727Den 0 1536 1172 895 785 r0727S0N1536 r0727S1536N1172
theorem r0727 : (∑ j : Row, |coeff 727 j|) ≤ 8/10^11 :=
  close_row 727 (p:=r0727Packed) (d:=r0727Den) (b:=1680) r0727Bits r0727Scale (by decide) r0727S0N2708
#print axioms r0727
end HopfSpec.MixedReport.FrozenRows.RowBatch
