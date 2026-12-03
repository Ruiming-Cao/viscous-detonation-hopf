import Round2uBatch0537P0
import Round2uBatch0537P1
import Round2uBatch0537P2
import Round2uBatch0537P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0537S0N1536 : Budget r0537Packed 537 r0537Den 0 1536 1814 := @join r0537Packed 537 r0537Den 0 768 768 439 1375 r0537Part0 r0537Part1
private theorem r0537S1536N1172 : Budget r0537Packed 537 r0537Den 1536 1172 1356 := @join r0537Packed 537 r0537Den 1536 768 404 1331 25 r0537Part2 r0537Part3
private theorem r0537S0N2708 : Budget r0537Packed 537 r0537Den 0 2708 3170 := @join r0537Packed 537 r0537Den 0 1536 1172 1814 1356 r0537S0N1536 r0537S1536N1172
theorem r0537 : (∑ j : Row, |coeff 537 j|) ≤ 8/10^11 :=
  close_row 537 (p:=r0537Packed) (d:=r0537Den) (b:=3170) r0537Bits r0537Scale (by decide) r0537S0N2708
#print axioms r0537
end HopfSpec.MixedReport.FrozenRows.RowBatch
