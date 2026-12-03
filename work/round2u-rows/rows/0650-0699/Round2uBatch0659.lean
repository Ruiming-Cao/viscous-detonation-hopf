import Round2uBatch0659P0
import Round2uBatch0659P1
import Round2uBatch0659P2
import Round2uBatch0659P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0659S0N1536 : Budget r0659Packed 659 r0659Den 0 1536 920 := @join r0659Packed 659 r0659Den 0 768 768 185 735 r0659Part0 r0659Part1
private theorem r0659S1536N1172 : Budget r0659Packed 659 r0659Den 1536 1172 754 := @join r0659Packed 659 r0659Den 1536 768 404 729 25 r0659Part2 r0659Part3
private theorem r0659S0N2708 : Budget r0659Packed 659 r0659Den 0 2708 1674 := @join r0659Packed 659 r0659Den 0 1536 1172 920 754 r0659S0N1536 r0659S1536N1172
theorem r0659 : (∑ j : Row, |coeff 659 j|) ≤ 8/10^11 :=
  close_row 659 (p:=r0659Packed) (d:=r0659Den) (b:=1674) r0659Bits r0659Scale (by decide) r0659S0N2708
#print axioms r0659
end HopfSpec.MixedReport.FrozenRows.RowBatch
