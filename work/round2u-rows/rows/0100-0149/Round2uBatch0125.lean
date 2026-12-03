import Round2uBatch0125P0
import Round2uBatch0125P1
import Round2uBatch0125P2
import Round2uBatch0125P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0125S0N1536 : Budget r0125Packed 125 r0125Den 0 1536 2382 := @join r0125Packed 125 r0125Den 0 768 768 1076 1306 r0125Part0 r0125Part1
private theorem r0125S1536N1172 : Budget r0125Packed 125 r0125Den 1536 1172 1332 := @join r0125Packed 125 r0125Den 1536 768 404 1307 25 r0125Part2 r0125Part3
private theorem r0125S0N2708 : Budget r0125Packed 125 r0125Den 0 2708 3714 := @join r0125Packed 125 r0125Den 0 1536 1172 2382 1332 r0125S0N1536 r0125S1536N1172
theorem r0125 : (∑ j : Row, |coeff 125 j|) ≤ 8/10^11 :=
  close_row 125 (p:=r0125Packed) (d:=r0125Den) (b:=3714) r0125Bits r0125Scale (by decide) r0125S0N2708
#print axioms r0125
end HopfSpec.MixedReport.FrozenRows.RowBatch
