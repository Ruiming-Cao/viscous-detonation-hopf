import Round2uBatch0135P0
import Round2uBatch0135P1
import Round2uBatch0135P2
import Round2uBatch0135P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0135S0N1536 : Budget r0135Packed 135 r0135Den 0 1536 1426 := @join r0135Packed 135 r0135Den 0 768 768 651 775 r0135Part0 r0135Part1
private theorem r0135S1536N1172 : Budget r0135Packed 135 r0135Den 1536 1172 774 := @join r0135Packed 135 r0135Den 1536 768 404 749 25 r0135Part2 r0135Part3
private theorem r0135S0N2708 : Budget r0135Packed 135 r0135Den 0 2708 2200 := @join r0135Packed 135 r0135Den 0 1536 1172 1426 774 r0135S0N1536 r0135S1536N1172
theorem r0135 : (∑ j : Row, |coeff 135 j|) ≤ 8/10^11 :=
  close_row 135 (p:=r0135Packed) (d:=r0135Den) (b:=2200) r0135Bits r0135Scale (by decide) r0135S0N2708
#print axioms r0135
end HopfSpec.MixedReport.FrozenRows.RowBatch
