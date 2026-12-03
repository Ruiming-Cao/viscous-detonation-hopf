import Round2uBatch0060P0
import Round2uBatch0060P1
import Round2uBatch0060P2
import Round2uBatch0060P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0060S0N1536 : Budget r0060Packed 60 r0060Den 0 1536 1082 := @join r0060Packed 60 r0060Den 0 768 768 508 574 r0060Part0 r0060Part1
private theorem r0060S1536N1172 : Budget r0060Packed 60 r0060Den 1536 1172 612 := @join r0060Packed 60 r0060Den 1536 768 404 587 25 r0060Part2 r0060Part3
private theorem r0060S0N2708 : Budget r0060Packed 60 r0060Den 0 2708 1694 := @join r0060Packed 60 r0060Den 0 1536 1172 1082 612 r0060S0N1536 r0060S1536N1172
theorem r0060 : (∑ j : Row, |coeff 60 j|) ≤ 8/10^11 :=
  close_row 60 (p:=r0060Packed) (d:=r0060Den) (b:=1694) r0060Bits r0060Scale (by decide) r0060S0N2708
#print axioms r0060
end HopfSpec.MixedReport.FrozenRows.RowBatch
