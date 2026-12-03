import Round2uBatch0544P0
import Round2uBatch0544P1
import Round2uBatch0544P2
import Round2uBatch0544P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0544S0N1536 : Budget r0544Packed 544 r0544Den 0 1536 763 := @join r0544Packed 544 r0544Den 0 768 768 199 564 r0544Part0 r0544Part1
private theorem r0544S1536N1172 : Budget r0544Packed 544 r0544Den 1536 1172 610 := @join r0544Packed 544 r0544Den 1536 768 404 585 25 r0544Part2 r0544Part3
private theorem r0544S0N2708 : Budget r0544Packed 544 r0544Den 0 2708 1373 := @join r0544Packed 544 r0544Den 0 1536 1172 763 610 r0544S0N1536 r0544S1536N1172
theorem r0544 : (∑ j : Row, |coeff 544 j|) ≤ 8/10^11 :=
  close_row 544 (p:=r0544Packed) (d:=r0544Den) (b:=1373) r0544Bits r0544Scale (by decide) r0544S0N2708
#print axioms r0544
end HopfSpec.MixedReport.FrozenRows.RowBatch
