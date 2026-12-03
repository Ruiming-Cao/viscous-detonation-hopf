import Round2uBatch0648P0
import Round2uBatch0648P1
import Round2uBatch0648P2
import Round2uBatch0648P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0648S0N1536 : Budget r0648Packed 648 r0648Den 0 1536 682 := @join r0648Packed 648 r0648Den 0 768 768 131 551 r0648Part0 r0648Part1
private theorem r0648S1536N1172 : Budget r0648Packed 648 r0648Den 1536 1172 608 := @join r0648Packed 648 r0648Den 1536 768 404 583 25 r0648Part2 r0648Part3
private theorem r0648S0N2708 : Budget r0648Packed 648 r0648Den 0 2708 1290 := @join r0648Packed 648 r0648Den 0 1536 1172 682 608 r0648S0N1536 r0648S1536N1172
theorem r0648 : (∑ j : Row, |coeff 648 j|) ≤ 8/10^11 :=
  close_row 648 (p:=r0648Packed) (d:=r0648Den) (b:=1290) r0648Bits r0648Scale (by decide) r0648S0N2708
#print axioms r0648
end HopfSpec.MixedReport.FrozenRows.RowBatch
