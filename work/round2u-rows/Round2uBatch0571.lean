import Round2uBatch0571P0
import Round2uBatch0571P1
import Round2uBatch0571P2
import Round2uBatch0571P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0571S0N1536 : Budget r0571Packed 571 r0571Den 0 1536 1045 := @join r0571Packed 571 r0571Den 0 768 768 258 787 r0571Part0 r0571Part1
private theorem r0571S1536N1172 : Budget r0571Packed 571 r0571Den 1536 1172 792 := @join r0571Packed 571 r0571Den 1536 768 404 767 25 r0571Part2 r0571Part3
private theorem r0571S0N2708 : Budget r0571Packed 571 r0571Den 0 2708 1837 := @join r0571Packed 571 r0571Den 0 1536 1172 1045 792 r0571S0N1536 r0571S1536N1172
theorem r0571 : (∑ j : Row, |coeff 571 j|) ≤ 8/10^11 :=
  close_row 571 (p:=r0571Packed) (d:=r0571Den) (b:=1837) r0571Bits r0571Scale (by decide) r0571S0N2708
#print axioms r0571
end HopfSpec.MixedReport.FrozenRows.RowBatch
