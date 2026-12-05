import Round2uBatch1250P0
import Round2uBatch1250P1
import Round2uBatch1250P2
import Round2uBatch1250P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1250S0N1536 : Budget r1250Packed 1250 r1250Den 0 1536 1111 := @join r1250Packed 1250 r1250Den 0 768 768 48 1063 r1250Part0 r1250Part1
private theorem r1250S1536N1172 : Budget r1250Packed 1250 r1250Den 1536 1172 2265 := @join r1250Packed 1250 r1250Den 1536 768 404 2240 25 r1250Part2 r1250Part3
private theorem r1250S0N2708 : Budget r1250Packed 1250 r1250Den 0 2708 3376 := @join r1250Packed 1250 r1250Den 0 1536 1172 1111 2265 r1250S0N1536 r1250S1536N1172
theorem r1250 : (∑ j : Row, |coeff 1250 j|) ≤ 8/10^11 :=
  close_row 1250 (p:=r1250Packed) (d:=r1250Den) (b:=3376) r1250Bits r1250Scale (by decide) r1250S0N2708
#print axioms r1250
end HopfSpec.MixedReport.FrozenRows.RowBatch
