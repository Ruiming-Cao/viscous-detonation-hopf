import Round2uBatch0840P0
import Round2uBatch0840P1
import Round2uBatch0840P2
import Round2uBatch0840P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0840S0N1536 : Budget r0840Packed 840 r0840Den 0 1536 613 := @join r0840Packed 840 r0840Den 0 768 768 48 565 r0840Part0 r0840Part1
private theorem r0840S1536N1172 : Budget r0840Packed 840 r0840Den 1536 1172 594 := @join r0840Packed 840 r0840Den 1536 768 404 569 25 r0840Part2 r0840Part3
private theorem r0840S0N2708 : Budget r0840Packed 840 r0840Den 0 2708 1207 := @join r0840Packed 840 r0840Den 0 1536 1172 613 594 r0840S0N1536 r0840S1536N1172
theorem r0840 : (∑ j : Row, |coeff 840 j|) ≤ 8/10^11 :=
  close_row 840 (p:=r0840Packed) (d:=r0840Den) (b:=1207) r0840Bits r0840Scale (by decide) r0840S0N2708
#print axioms r0840
end HopfSpec.MixedReport.FrozenRows.RowBatch
