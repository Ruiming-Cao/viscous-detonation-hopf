import Round2uBatch0407P0
import Round2uBatch0407P1
import Round2uBatch0407P2
import Round2uBatch0407P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0407S0N1536 : Budget r0407Packed 407 r0407Den 0 1536 1201 := @join r0407Packed 407 r0407Den 0 768 768 415 786 r0407Part0 r0407Part1
private theorem r0407S1536N1172 : Budget r0407Packed 407 r0407Den 1536 1172 789 := @join r0407Packed 407 r0407Den 1536 768 404 764 25 r0407Part2 r0407Part3
private theorem r0407S0N2708 : Budget r0407Packed 407 r0407Den 0 2708 1990 := @join r0407Packed 407 r0407Den 0 1536 1172 1201 789 r0407S0N1536 r0407S1536N1172
theorem r0407 : (∑ j : Row, |coeff 407 j|) ≤ 8/10^11 :=
  close_row 407 (p:=r0407Packed) (d:=r0407Den) (b:=1990) r0407Bits r0407Scale (by decide) r0407S0N2708
#print axioms r0407
end HopfSpec.MixedReport.FrozenRows.RowBatch
