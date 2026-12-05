import Round2uBatch1516P0
import Round2uBatch1516P1
import Round2uBatch1516P2
import Round2uBatch1516P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1516S0N1536 : Budget r1516Packed 1516 r1516Den 0 1536 123 := @join r1516Packed 1516 r1516Den 0 768 768 48 75 r1516Part0 r1516Part1
private theorem r1516S1536N1172 : Budget r1516Packed 1516 r1516Den 1536 1172 613 := @join r1516Packed 1516 r1516Den 1536 768 404 588 25 r1516Part2 r1516Part3
private theorem r1516S0N2708 : Budget r1516Packed 1516 r1516Den 0 2708 736 := @join r1516Packed 1516 r1516Den 0 1536 1172 123 613 r1516S0N1536 r1516S1536N1172
theorem r1516 : (∑ j : Row, |coeff 1516 j|) ≤ 8/10^11 :=
  close_row 1516 (p:=r1516Packed) (d:=r1516Den) (b:=736) r1516Bits r1516Scale (by decide) r1516S0N2708
#print axioms r1516
end HopfSpec.MixedReport.FrozenRows.RowBatch
