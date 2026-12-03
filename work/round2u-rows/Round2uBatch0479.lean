import Round2uBatch0479P0
import Round2uBatch0479P1
import Round2uBatch0479P2
import Round2uBatch0479P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0479S0N1536 : Budget r0479Packed 479 r0479Den 0 1536 1086 := @join r0479Packed 479 r0479Den 0 768 768 350 736 r0479Part0 r0479Part1
private theorem r0479S1536N1172 : Budget r0479Packed 479 r0479Den 1536 1172 781 := @join r0479Packed 479 r0479Den 1536 768 404 756 25 r0479Part2 r0479Part3
private theorem r0479S0N2708 : Budget r0479Packed 479 r0479Den 0 2708 1867 := @join r0479Packed 479 r0479Den 0 1536 1172 1086 781 r0479S0N1536 r0479S1536N1172
theorem r0479 : (∑ j : Row, |coeff 479 j|) ≤ 8/10^11 :=
  close_row 479 (p:=r0479Packed) (d:=r0479Den) (b:=1867) r0479Bits r0479Scale (by decide) r0479S0N2708
#print axioms r0479
end HopfSpec.MixedReport.FrozenRows.RowBatch
