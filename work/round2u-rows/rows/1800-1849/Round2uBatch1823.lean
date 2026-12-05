import Round2uBatch1823P0
import Round2uBatch1823P1
import Round2uBatch1823P2
import Round2uBatch1823P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1823S0N1536 : Budget r1823Packed 1823 r1823Den 0 1536 96 := @join r1823Packed 1823 r1823Den 0 768 768 48 48 r1823Part0 r1823Part1
private theorem r1823S1536N1172 : Budget r1823Packed 1823 r1823Den 1536 1172 539 := @join r1823Packed 1823 r1823Den 1536 768 404 514 25 r1823Part2 r1823Part3
private theorem r1823S0N2708 : Budget r1823Packed 1823 r1823Den 0 2708 635 := @join r1823Packed 1823 r1823Den 0 1536 1172 96 539 r1823S0N1536 r1823S1536N1172
theorem r1823 : (∑ j : Row, |coeff 1823 j|) ≤ 8/10^11 :=
  close_row 1823 (p:=r1823Packed) (d:=r1823Den) (b:=635) r1823Bits r1823Scale (by decide) r1823S0N2708
#print axioms r1823
end HopfSpec.MixedReport.FrozenRows.RowBatch
