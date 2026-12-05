import Round2uBatch1075P0
import Round2uBatch1075P1
import Round2uBatch1075P2
import Round2uBatch1075P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1075S0N1536 : Budget r1075Packed 1075 r1075Den 0 1536 580 := @join r1075Packed 1075 r1075Den 0 768 768 48 532 r1075Part0 r1075Part1
private theorem r1075S1536N1172 : Budget r1075Packed 1075 r1075Den 1536 1172 780 := @join r1075Packed 1075 r1075Den 1536 768 404 755 25 r1075Part2 r1075Part3
private theorem r1075S0N2708 : Budget r1075Packed 1075 r1075Den 0 2708 1360 := @join r1075Packed 1075 r1075Den 0 1536 1172 580 780 r1075S0N1536 r1075S1536N1172
theorem r1075 : (∑ j : Row, |coeff 1075 j|) ≤ 8/10^11 :=
  close_row 1075 (p:=r1075Packed) (d:=r1075Den) (b:=1360) r1075Bits r1075Scale (by decide) r1075S0N2708
#print axioms r1075
end HopfSpec.MixedReport.FrozenRows.RowBatch
