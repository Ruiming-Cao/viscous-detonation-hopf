import Round2uBatch1988P0
import Round2uBatch1988P1
import Round2uBatch1988P2
import Round2uBatch1988P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1988S0N1536 : Budget r1988Packed 1988 r1988Den 0 1536 96 := @join r1988Packed 1988 r1988Den 0 768 768 48 48 r1988Part0 r1988Part1
private theorem r1988S1536N1172 : Budget r1988Packed 1988 r1988Den 1536 1172 239 := @join r1988Packed 1988 r1988Den 1536 768 404 214 25 r1988Part2 r1988Part3
private theorem r1988S0N2708 : Budget r1988Packed 1988 r1988Den 0 2708 335 := @join r1988Packed 1988 r1988Den 0 1536 1172 96 239 r1988S0N1536 r1988S1536N1172
theorem r1988 : (∑ j : Row, |coeff 1988 j|) ≤ 8/10^11 :=
  close_row 1988 (p:=r1988Packed) (d:=r1988Den) (b:=335) r1988Bits r1988Scale (by decide) r1988S0N2708
#print axioms r1988
end HopfSpec.MixedReport.FrozenRows.RowBatch
