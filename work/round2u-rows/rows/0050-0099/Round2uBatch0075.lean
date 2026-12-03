import Round2uBatch0075P0
import Round2uBatch0075P1
import Round2uBatch0075P2
import Round2uBatch0075P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0075S0N1536 : Budget r0075Packed 75 r0075Den 0 1536 1480 := @join r0075Packed 75 r0075Den 0 768 768 700 780 r0075Part0 r0075Part1
private theorem r0075S1536N1172 : Budget r0075Packed 75 r0075Den 1536 1172 815 := @join r0075Packed 75 r0075Den 1536 768 404 790 25 r0075Part2 r0075Part3
private theorem r0075S0N2708 : Budget r0075Packed 75 r0075Den 0 2708 2295 := @join r0075Packed 75 r0075Den 0 1536 1172 1480 815 r0075S0N1536 r0075S1536N1172
theorem r0075 : (∑ j : Row, |coeff 75 j|) ≤ 8/10^11 :=
  close_row 75 (p:=r0075Packed) (d:=r0075Den) (b:=2295) r0075Bits r0075Scale (by decide) r0075S0N2708
#print axioms r0075
end HopfSpec.MixedReport.FrozenRows.RowBatch
