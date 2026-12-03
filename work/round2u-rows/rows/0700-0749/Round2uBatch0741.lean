import Round2uBatch0741P0
import Round2uBatch0741P1
import Round2uBatch0741P2
import Round2uBatch0741P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0741S0N1536 : Budget r0741Packed 741 r0741Den 0 1536 1494 := @join r0741Packed 741 r0741Den 0 768 768 110 1384 r0741Part0 r0741Part1
private theorem r0741S1536N1172 : Budget r0741Packed 741 r0741Den 1536 1172 1526 := @join r0741Packed 741 r0741Den 1536 768 404 1501 25 r0741Part2 r0741Part3
private theorem r0741S0N2708 : Budget r0741Packed 741 r0741Den 0 2708 3020 := @join r0741Packed 741 r0741Den 0 1536 1172 1494 1526 r0741S0N1536 r0741S1536N1172
theorem r0741 : (∑ j : Row, |coeff 741 j|) ≤ 8/10^11 :=
  close_row 741 (p:=r0741Packed) (d:=r0741Den) (b:=3020) r0741Bits r0741Scale (by decide) r0741S0N2708
#print axioms r0741
end HopfSpec.MixedReport.FrozenRows.RowBatch
