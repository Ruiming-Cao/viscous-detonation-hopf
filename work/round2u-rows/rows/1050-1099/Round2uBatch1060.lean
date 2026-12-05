import Round2uBatch1060P0
import Round2uBatch1060P1
import Round2uBatch1060P2
import Round2uBatch1060P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1060S0N1536 : Budget r1060Packed 1060 r1060Den 0 1536 444 := @join r1060Packed 1060 r1060Den 0 768 768 48 396 r1060Part0 r1060Part1
private theorem r1060S1536N1172 : Budget r1060Packed 1060 r1060Den 1536 1172 592 := @join r1060Packed 1060 r1060Den 1536 768 404 567 25 r1060Part2 r1060Part3
private theorem r1060S0N2708 : Budget r1060Packed 1060 r1060Den 0 2708 1036 := @join r1060Packed 1060 r1060Den 0 1536 1172 444 592 r1060S0N1536 r1060S1536N1172
theorem r1060 : (∑ j : Row, |coeff 1060 j|) ≤ 8/10^11 :=
  close_row 1060 (p:=r1060Packed) (d:=r1060Den) (b:=1036) r1060Bits r1060Scale (by decide) r1060S0N2708
#print axioms r1060
end HopfSpec.MixedReport.FrozenRows.RowBatch
