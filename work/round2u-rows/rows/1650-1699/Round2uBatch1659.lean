import Round2uBatch1659P0
import Round2uBatch1659P1
import Round2uBatch1659P2
import Round2uBatch1659P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1659S0N1536 : Budget r1659Packed 1659 r1659Den 0 1536 96 := @join r1659Packed 1659 r1659Den 0 768 768 48 48 r1659Part0 r1659Part1
private theorem r1659S1536N1172 : Budget r1659Packed 1659 r1659Den 1536 1172 638 := @join r1659Packed 1659 r1659Den 1536 768 404 613 25 r1659Part2 r1659Part3
private theorem r1659S0N2708 : Budget r1659Packed 1659 r1659Den 0 2708 734 := @join r1659Packed 1659 r1659Den 0 1536 1172 96 638 r1659S0N1536 r1659S1536N1172
theorem r1659 : (∑ j : Row, |coeff 1659 j|) ≤ 8/10^11 :=
  close_row 1659 (p:=r1659Packed) (d:=r1659Den) (b:=734) r1659Bits r1659Scale (by decide) r1659S0N2708
#print axioms r1659
end HopfSpec.MixedReport.FrozenRows.RowBatch
