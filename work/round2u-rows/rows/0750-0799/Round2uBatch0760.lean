import Round2uBatch0760P0
import Round2uBatch0760P1
import Round2uBatch0760P2
import Round2uBatch0760P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0760S0N1536 : Budget r0760Packed 760 r0760Den 0 1536 664 := @join r0760Packed 760 r0760Den 0 768 768 61 603 r0760Part0 r0760Part1
private theorem r0760S1536N1172 : Budget r0760Packed 760 r0760Den 1536 1172 610 := @join r0760Packed 760 r0760Den 1536 768 404 585 25 r0760Part2 r0760Part3
private theorem r0760S0N2708 : Budget r0760Packed 760 r0760Den 0 2708 1274 := @join r0760Packed 760 r0760Den 0 1536 1172 664 610 r0760S0N1536 r0760S1536N1172
theorem r0760 : (∑ j : Row, |coeff 760 j|) ≤ 8/10^11 :=
  close_row 760 (p:=r0760Packed) (d:=r0760Den) (b:=1274) r0760Bits r0760Scale (by decide) r0760S0N2708
#print axioms r0760
end HopfSpec.MixedReport.FrozenRows.RowBatch
