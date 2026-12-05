import Round2uBatch0971P0
import Round2uBatch0971P1
import Round2uBatch0971P2
import Round2uBatch0971P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0971S0N1536 : Budget r0971Packed 971 r0971Den 0 1536 666 := @join r0971Packed 971 r0971Den 0 768 768 48 618 r0971Part0 r0971Part1
private theorem r0971S1536N1172 : Budget r0971Packed 971 r0971Den 1536 1172 744 := @join r0971Packed 971 r0971Den 1536 768 404 719 25 r0971Part2 r0971Part3
private theorem r0971S0N2708 : Budget r0971Packed 971 r0971Den 0 2708 1410 := @join r0971Packed 971 r0971Den 0 1536 1172 666 744 r0971S0N1536 r0971S1536N1172
theorem r0971 : (∑ j : Row, |coeff 971 j|) ≤ 8/10^11 :=
  close_row 971 (p:=r0971Packed) (d:=r0971Den) (b:=1410) r0971Bits r0971Scale (by decide) r0971S0N2708
#print axioms r0971
end HopfSpec.MixedReport.FrozenRows.RowBatch
