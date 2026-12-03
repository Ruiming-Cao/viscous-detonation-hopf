import Round2uBatch0036P0
import Round2uBatch0036P1
import Round2uBatch0036P2
import Round2uBatch0036P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0036S0N1536 : Budget r0036Packed 36 r0036Den 0 1536 1105 := @join r0036Packed 36 r0036Den 0 768 768 523 582 r0036Part0 r0036Part1
private theorem r0036S1536N1172 : Budget r0036Packed 36 r0036Den 1536 1172 567 := @join r0036Packed 36 r0036Den 1536 768 404 542 25 r0036Part2 r0036Part3
private theorem r0036S0N2708 : Budget r0036Packed 36 r0036Den 0 2708 1672 := @join r0036Packed 36 r0036Den 0 1536 1172 1105 567 r0036S0N1536 r0036S1536N1172
theorem r0036 : (∑ j : Row, |coeff 36 j|) ≤ 8/10^11 :=
  close_row 36 (p:=r0036Packed) (d:=r0036Den) (b:=1672) r0036Bits r0036Scale (by decide) r0036S0N2708
#print axioms r0036
end HopfSpec.MixedReport.FrozenRows.RowBatch
