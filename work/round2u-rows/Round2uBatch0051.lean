import Round2uBatch0051P0
import Round2uBatch0051P1
import Round2uBatch0051P2
import Round2uBatch0051P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0051S0N1536 : Budget r0051Packed 51 r0051Den 0 1536 1442 := @join r0051Packed 51 r0051Den 0 768 768 726 716 r0051Part0 r0051Part1
private theorem r0051S1536N1172 : Budget r0051Packed 51 r0051Den 1536 1172 837 := @join r0051Packed 51 r0051Den 1536 768 404 812 25 r0051Part2 r0051Part3
private theorem r0051S0N2708 : Budget r0051Packed 51 r0051Den 0 2708 2279 := @join r0051Packed 51 r0051Den 0 1536 1172 1442 837 r0051S0N1536 r0051S1536N1172
theorem r0051 : (∑ j : Row, |coeff 51 j|) ≤ 8/10^11 :=
  close_row 51 (p:=r0051Packed) (d:=r0051Den) (b:=2279) r0051Bits r0051Scale (by decide) r0051S0N2708
#print axioms r0051
end HopfSpec.MixedReport.FrozenRows.RowBatch
