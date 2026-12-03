import Round2uBatch0548P0
import Round2uBatch0548P1
import Round2uBatch0548P2
import Round2uBatch0548P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0548S0N1536 : Budget r0548Packed 548 r0548Den 0 1536 789 := @join r0548Packed 548 r0548Den 0 768 768 196 593 r0548Part0 r0548Part1
private theorem r0548S1536N1172 : Budget r0548Packed 548 r0548Den 1536 1172 630 := @join r0548Packed 548 r0548Den 1536 768 404 605 25 r0548Part2 r0548Part3
private theorem r0548S0N2708 : Budget r0548Packed 548 r0548Den 0 2708 1419 := @join r0548Packed 548 r0548Den 0 1536 1172 789 630 r0548S0N1536 r0548S1536N1172
theorem r0548 : (∑ j : Row, |coeff 548 j|) ≤ 8/10^11 :=
  close_row 548 (p:=r0548Packed) (d:=r0548Den) (b:=1419) r0548Bits r0548Scale (by decide) r0548S0N2708
#print axioms r0548
end HopfSpec.MixedReport.FrozenRows.RowBatch
