import Round2uBatch0692P0
import Round2uBatch0692P1
import Round2uBatch0692P2
import Round2uBatch0692P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0692S0N1536 : Budget r0692Packed 692 r0692Den 0 1536 657 := @join r0692Packed 692 r0692Den 0 768 768 99 558 r0692Part0 r0692Part1
private theorem r0692S1536N1172 : Budget r0692Packed 692 r0692Den 1536 1172 630 := @join r0692Packed 692 r0692Den 1536 768 404 605 25 r0692Part2 r0692Part3
private theorem r0692S0N2708 : Budget r0692Packed 692 r0692Den 0 2708 1287 := @join r0692Packed 692 r0692Den 0 1536 1172 657 630 r0692S0N1536 r0692S1536N1172
theorem r0692 : (∑ j : Row, |coeff 692 j|) ≤ 8/10^11 :=
  close_row 692 (p:=r0692Packed) (d:=r0692Den) (b:=1287) r0692Bits r0692Scale (by decide) r0692S0N2708
#print axioms r0692
end HopfSpec.MixedReport.FrozenRows.RowBatch
