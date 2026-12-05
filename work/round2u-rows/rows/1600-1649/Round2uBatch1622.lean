import Round2uBatch1622P0
import Round2uBatch1622P1
import Round2uBatch1622P2
import Round2uBatch1622P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1622S0N1536 : Budget r1622Packed 1622 r1622Den 0 1536 96 := @join r1622Packed 1622 r1622Den 0 768 768 48 48 r1622Part0 r1622Part1
private theorem r1622S1536N1172 : Budget r1622Packed 1622 r1622Den 1536 1172 2041 := @join r1622Packed 1622 r1622Den 1536 768 404 2016 25 r1622Part2 r1622Part3
private theorem r1622S0N2708 : Budget r1622Packed 1622 r1622Den 0 2708 2137 := @join r1622Packed 1622 r1622Den 0 1536 1172 96 2041 r1622S0N1536 r1622S1536N1172
theorem r1622 : (∑ j : Row, |coeff 1622 j|) ≤ 8/10^11 :=
  close_row 1622 (p:=r1622Packed) (d:=r1622Den) (b:=2137) r1622Bits r1622Scale (by decide) r1622S0N2708
#print axioms r1622
end HopfSpec.MixedReport.FrozenRows.RowBatch
