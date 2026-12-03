import Round2uBatch0619P0
import Round2uBatch0619P1
import Round2uBatch0619P2
import Round2uBatch0619P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0619S0N1536 : Budget r0619Packed 619 r0619Den 0 1536 987 := @join r0619Packed 619 r0619Den 0 768 768 219 768 r0619Part0 r0619Part1
private theorem r0619S1536N1172 : Budget r0619Packed 619 r0619Den 1536 1172 833 := @join r0619Packed 619 r0619Den 1536 768 404 808 25 r0619Part2 r0619Part3
private theorem r0619S0N2708 : Budget r0619Packed 619 r0619Den 0 2708 1820 := @join r0619Packed 619 r0619Den 0 1536 1172 987 833 r0619S0N1536 r0619S1536N1172
theorem r0619 : (∑ j : Row, |coeff 619 j|) ≤ 8/10^11 :=
  close_row 619 (p:=r0619Packed) (d:=r0619Den) (b:=1820) r0619Bits r0619Scale (by decide) r0619S0N2708
#print axioms r0619
end HopfSpec.MixedReport.FrozenRows.RowBatch
