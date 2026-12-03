import Round2uBatch0564P0
import Round2uBatch0564P1
import Round2uBatch0564P2
import Round2uBatch0564P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0564S0N1536 : Budget r0564Packed 564 r0564Den 0 1536 789 := @join r0564Packed 564 r0564Den 0 768 768 182 607 r0564Part0 r0564Part1
private theorem r0564S1536N1172 : Budget r0564Packed 564 r0564Den 1536 1172 595 := @join r0564Packed 564 r0564Den 1536 768 404 570 25 r0564Part2 r0564Part3
private theorem r0564S0N2708 : Budget r0564Packed 564 r0564Den 0 2708 1384 := @join r0564Packed 564 r0564Den 0 1536 1172 789 595 r0564S0N1536 r0564S1536N1172
theorem r0564 : (∑ j : Row, |coeff 564 j|) ≤ 8/10^11 :=
  close_row 564 (p:=r0564Packed) (d:=r0564Den) (b:=1384) r0564Bits r0564Scale (by decide) r0564S0N2708
#print axioms r0564
end HopfSpec.MixedReport.FrozenRows.RowBatch
