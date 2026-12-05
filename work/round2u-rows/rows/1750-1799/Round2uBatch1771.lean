import Round2uBatch1771P0
import Round2uBatch1771P1
import Round2uBatch1771P2
import Round2uBatch1771P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1771S0N1536 : Budget r1771Packed 1771 r1771Den 0 1536 96 := @join r1771Packed 1771 r1771Den 0 768 768 48 48 r1771Part0 r1771Part1
private theorem r1771S1536N1172 : Budget r1771Packed 1771 r1771Den 1536 1172 568 := @join r1771Packed 1771 r1771Den 1536 768 404 543 25 r1771Part2 r1771Part3
private theorem r1771S0N2708 : Budget r1771Packed 1771 r1771Den 0 2708 664 := @join r1771Packed 1771 r1771Den 0 1536 1172 96 568 r1771S0N1536 r1771S1536N1172
theorem r1771 : (∑ j : Row, |coeff 1771 j|) ≤ 8/10^11 :=
  close_row 1771 (p:=r1771Packed) (d:=r1771Den) (b:=664) r1771Bits r1771Scale (by decide) r1771S0N2708
#print axioms r1771
end HopfSpec.MixedReport.FrozenRows.RowBatch
