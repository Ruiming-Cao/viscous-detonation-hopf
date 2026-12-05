import Round2uBatch1648P0
import Round2uBatch1648P1
import Round2uBatch1648P2
import Round2uBatch1648P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1648S0N1536 : Budget r1648Packed 1648 r1648Den 0 1536 96 := @join r1648Packed 1648 r1648Den 0 768 768 48 48 r1648Part0 r1648Part1
private theorem r1648S1536N1172 : Budget r1648Packed 1648 r1648Den 1536 1172 533 := @join r1648Packed 1648 r1648Den 1536 768 404 508 25 r1648Part2 r1648Part3
private theorem r1648S0N2708 : Budget r1648Packed 1648 r1648Den 0 2708 629 := @join r1648Packed 1648 r1648Den 0 1536 1172 96 533 r1648S0N1536 r1648S1536N1172
theorem r1648 : (∑ j : Row, |coeff 1648 j|) ≤ 8/10^11 :=
  close_row 1648 (p:=r1648Packed) (d:=r1648Den) (b:=629) r1648Bits r1648Scale (by decide) r1648S0N2708
#print axioms r1648
end HopfSpec.MixedReport.FrozenRows.RowBatch
