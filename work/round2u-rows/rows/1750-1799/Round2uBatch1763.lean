import Round2uBatch1763P0
import Round2uBatch1763P1
import Round2uBatch1763P2
import Round2uBatch1763P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1763S0N1536 : Budget r1763Packed 1763 r1763Den 0 1536 96 := @join r1763Packed 1763 r1763Den 0 768 768 48 48 r1763Part0 r1763Part1
private theorem r1763S1536N1172 : Budget r1763Packed 1763 r1763Den 1536 1172 559 := @join r1763Packed 1763 r1763Den 1536 768 404 534 25 r1763Part2 r1763Part3
private theorem r1763S0N2708 : Budget r1763Packed 1763 r1763Den 0 2708 655 := @join r1763Packed 1763 r1763Den 0 1536 1172 96 559 r1763S0N1536 r1763S1536N1172
theorem r1763 : (∑ j : Row, |coeff 1763 j|) ≤ 8/10^11 :=
  close_row 1763 (p:=r1763Packed) (d:=r1763Den) (b:=655) r1763Bits r1763Scale (by decide) r1763S0N2708
#print axioms r1763
end HopfSpec.MixedReport.FrozenRows.RowBatch
