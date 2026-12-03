import Round2uBatch0250P0
import Round2uBatch0250P1
import Round2uBatch0250P2
import Round2uBatch0250P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0250S0N1536 : Budget r0250Packed 250 r0250Den 0 1536 3923 := @join r0250Packed 250 r0250Den 0 768 768 1598 2325 r0250Part0 r0250Part1
private theorem r0250S1536N1172 : Budget r0250Packed 250 r0250Den 1536 1172 2227 := @join r0250Packed 250 r0250Den 1536 768 404 2202 25 r0250Part2 r0250Part3
private theorem r0250S0N2708 : Budget r0250Packed 250 r0250Den 0 2708 6150 := @join r0250Packed 250 r0250Den 0 1536 1172 3923 2227 r0250S0N1536 r0250S1536N1172
theorem r0250 : (∑ j : Row, |coeff 250 j|) ≤ 8/10^11 :=
  close_row 250 (p:=r0250Packed) (d:=r0250Den) (b:=6150) r0250Bits r0250Scale (by decide) r0250S0N2708
#print axioms r0250
end HopfSpec.MixedReport.FrozenRows.RowBatch
