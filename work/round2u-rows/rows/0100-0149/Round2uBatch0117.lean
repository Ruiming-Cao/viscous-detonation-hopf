import Round2uBatch0117P0
import Round2uBatch0117P1
import Round2uBatch0117P2
import Round2uBatch0117P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0117S0N1536 : Budget r0117Packed 117 r0117Den 0 1536 2435 := @join r0117Packed 117 r0117Den 0 768 768 1082 1353 r0117Part0 r0117Part1
private theorem r0117S1536N1172 : Budget r0117Packed 117 r0117Den 1536 1172 1421 := @join r0117Packed 117 r0117Den 1536 768 404 1396 25 r0117Part2 r0117Part3
private theorem r0117S0N2708 : Budget r0117Packed 117 r0117Den 0 2708 3856 := @join r0117Packed 117 r0117Den 0 1536 1172 2435 1421 r0117S0N1536 r0117S1536N1172
theorem r0117 : (∑ j : Row, |coeff 117 j|) ≤ 8/10^11 :=
  close_row 117 (p:=r0117Packed) (d:=r0117Den) (b:=3856) r0117Bits r0117Scale (by decide) r0117S0N2708
#print axioms r0117
end HopfSpec.MixedReport.FrozenRows.RowBatch
