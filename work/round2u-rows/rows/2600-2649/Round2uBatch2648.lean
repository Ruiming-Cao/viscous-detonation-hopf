import Round2uBatch2648P0
import Round2uBatch2648P1
import Round2uBatch2648P2
import Round2uBatch2648P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2648S0N1536 : Budget r2648Packed 2648 r2648Den 0 1536 96 := @join r2648Packed 2648 r2648Den 0 768 768 48 48 r2648Part0 r2648Part1
private theorem r2648S1536N1172 : Budget r2648Packed 2648 r2648Den 1536 1172 425 := @join r2648Packed 2648 r2648Den 1536 768 404 48 377 r2648Part2 r2648Part3
private theorem r2648S0N2708 : Budget r2648Packed 2648 r2648Den 0 2708 521 := @join r2648Packed 2648 r2648Den 0 1536 1172 96 425 r2648S0N1536 r2648S1536N1172
theorem r2648 : (∑ j : Row, |coeff 2648 j|) ≤ 8/10^11 :=
  close_row 2648 (p:=r2648Packed) (d:=r2648Den) (b:=521) r2648Bits r2648Scale (by decide) r2648S0N2708
#print axioms r2648
end HopfSpec.MixedReport.FrozenRows.RowBatch
