import Round2uBatch1643P0
import Round2uBatch1643P1
import Round2uBatch1643P2
import Round2uBatch1643P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1643S0N1536 : Budget r1643Packed 1643 r1643Den 0 1536 96 := @join r1643Packed 1643 r1643Den 0 768 768 48 48 r1643Part0 r1643Part1
private theorem r1643S1536N1172 : Budget r1643Packed 1643 r1643Den 1536 1172 726 := @join r1643Packed 1643 r1643Den 1536 768 404 701 25 r1643Part2 r1643Part3
private theorem r1643S0N2708 : Budget r1643Packed 1643 r1643Den 0 2708 822 := @join r1643Packed 1643 r1643Den 0 1536 1172 96 726 r1643S0N1536 r1643S1536N1172
theorem r1643 : (∑ j : Row, |coeff 1643 j|) ≤ 8/10^11 :=
  close_row 1643 (p:=r1643Packed) (d:=r1643Den) (b:=822) r1643Bits r1643Scale (by decide) r1643S0N2708
#print axioms r1643
end HopfSpec.MixedReport.FrozenRows.RowBatch
