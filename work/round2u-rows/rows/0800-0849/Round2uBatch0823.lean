import Round2uBatch0823P0
import Round2uBatch0823P1
import Round2uBatch0823P2
import Round2uBatch0823P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0823S0N1536 : Budget r0823Packed 823 r0823Den 0 1536 816 := @join r0823Packed 823 r0823Den 0 768 768 48 768 r0823Part0 r0823Part1
private theorem r0823S1536N1172 : Budget r0823Packed 823 r0823Den 1536 1172 785 := @join r0823Packed 823 r0823Den 1536 768 404 760 25 r0823Part2 r0823Part3
private theorem r0823S0N2708 : Budget r0823Packed 823 r0823Den 0 2708 1601 := @join r0823Packed 823 r0823Den 0 1536 1172 816 785 r0823S0N1536 r0823S1536N1172
theorem r0823 : (∑ j : Row, |coeff 823 j|) ≤ 8/10^11 :=
  close_row 823 (p:=r0823Packed) (d:=r0823Den) (b:=1601) r0823Bits r0823Scale (by decide) r0823S0N2708
#print axioms r0823
end HopfSpec.MixedReport.FrozenRows.RowBatch
