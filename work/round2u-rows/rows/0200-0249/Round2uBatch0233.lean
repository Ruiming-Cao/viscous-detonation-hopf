import Round2uBatch0233P0
import Round2uBatch0233P1
import Round2uBatch0233P2
import Round2uBatch0233P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0233S0N1536 : Budget r0233Packed 233 r0233Den 0 1536 2272 := @join r0233Packed 233 r0233Den 0 768 768 913 1359 r0233Part0 r0233Part1
private theorem r0233S1536N1172 : Budget r0233Packed 233 r0233Den 1536 1172 1460 := @join r0233Packed 233 r0233Den 1536 768 404 1435 25 r0233Part2 r0233Part3
private theorem r0233S0N2708 : Budget r0233Packed 233 r0233Den 0 2708 3732 := @join r0233Packed 233 r0233Den 0 1536 1172 2272 1460 r0233S0N1536 r0233S1536N1172
theorem r0233 : (∑ j : Row, |coeff 233 j|) ≤ 8/10^11 :=
  close_row 233 (p:=r0233Packed) (d:=r0233Den) (b:=3732) r0233Bits r0233Scale (by decide) r0233S0N2708
#print axioms r0233
end HopfSpec.MixedReport.FrozenRows.RowBatch
