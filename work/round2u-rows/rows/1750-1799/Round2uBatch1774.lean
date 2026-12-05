import Round2uBatch1774P0
import Round2uBatch1774P1
import Round2uBatch1774P2
import Round2uBatch1774P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1774S0N1536 : Budget r1774Packed 1774 r1774Den 0 1536 96 := @join r1774Packed 1774 r1774Den 0 768 768 48 48 r1774Part0 r1774Part1
private theorem r1774S1536N1172 : Budget r1774Packed 1774 r1774Den 1536 1172 1494 := @join r1774Packed 1774 r1774Den 1536 768 404 1469 25 r1774Part2 r1774Part3
private theorem r1774S0N2708 : Budget r1774Packed 1774 r1774Den 0 2708 1590 := @join r1774Packed 1774 r1774Den 0 1536 1172 96 1494 r1774S0N1536 r1774S1536N1172
theorem r1774 : (∑ j : Row, |coeff 1774 j|) ≤ 8/10^11 :=
  close_row 1774 (p:=r1774Packed) (d:=r1774Den) (b:=1590) r1774Bits r1774Scale (by decide) r1774S0N2708
#print axioms r1774
end HopfSpec.MixedReport.FrozenRows.RowBatch
