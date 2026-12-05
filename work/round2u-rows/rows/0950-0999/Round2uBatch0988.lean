import Round2uBatch0988P0
import Round2uBatch0988P1
import Round2uBatch0988P2
import Round2uBatch0988P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0988S0N1536 : Budget r0988Packed 988 r0988Den 0 1536 491 := @join r0988Packed 988 r0988Den 0 768 768 48 443 r0988Part0 r0988Part1
private theorem r0988S1536N1172 : Budget r0988Packed 988 r0988Den 1536 1172 562 := @join r0988Packed 988 r0988Den 1536 768 404 537 25 r0988Part2 r0988Part3
private theorem r0988S0N2708 : Budget r0988Packed 988 r0988Den 0 2708 1053 := @join r0988Packed 988 r0988Den 0 1536 1172 491 562 r0988S0N1536 r0988S1536N1172
theorem r0988 : (∑ j : Row, |coeff 988 j|) ≤ 8/10^11 :=
  close_row 988 (p:=r0988Packed) (d:=r0988Den) (b:=1053) r0988Bits r0988Scale (by decide) r0988S0N2708
#print axioms r0988
end HopfSpec.MixedReport.FrozenRows.RowBatch
