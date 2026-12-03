import Round2uBatch0459P0
import Round2uBatch0459P1
import Round2uBatch0459P2
import Round2uBatch0459P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0459S0N1536 : Budget r0459Packed 459 r0459Den 0 1536 1108 := @join r0459Packed 459 r0459Den 0 768 768 369 739 r0459Part0 r0459Part1
private theorem r0459S1536N1172 : Budget r0459Packed 459 r0459Den 1536 1172 829 := @join r0459Packed 459 r0459Den 1536 768 404 804 25 r0459Part2 r0459Part3
private theorem r0459S0N2708 : Budget r0459Packed 459 r0459Den 0 2708 1937 := @join r0459Packed 459 r0459Den 0 1536 1172 1108 829 r0459S0N1536 r0459S1536N1172
theorem r0459 : (∑ j : Row, |coeff 459 j|) ≤ 8/10^11 :=
  close_row 459 (p:=r0459Packed) (d:=r0459Den) (b:=1937) r0459Bits r0459Scale (by decide) r0459S0N2708
#print axioms r0459
end HopfSpec.MixedReport.FrozenRows.RowBatch
