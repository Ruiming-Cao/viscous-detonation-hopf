import Round2uBatch1476P0
import Round2uBatch1476P1
import Round2uBatch1476P2
import Round2uBatch1476P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1476S0N1536 : Budget r1476Packed 1476 r1476Den 0 1536 142 := @join r1476Packed 1476 r1476Den 0 768 768 48 94 r1476Part0 r1476Part1
private theorem r1476S1536N1172 : Budget r1476Packed 1476 r1476Den 1536 1172 606 := @join r1476Packed 1476 r1476Den 1536 768 404 581 25 r1476Part2 r1476Part3
private theorem r1476S0N2708 : Budget r1476Packed 1476 r1476Den 0 2708 748 := @join r1476Packed 1476 r1476Den 0 1536 1172 142 606 r1476S0N1536 r1476S1536N1172
theorem r1476 : (∑ j : Row, |coeff 1476 j|) ≤ 8/10^11 :=
  close_row 1476 (p:=r1476Packed) (d:=r1476Den) (b:=748) r1476Bits r1476Scale (by decide) r1476S0N2708
#print axioms r1476
end HopfSpec.MixedReport.FrozenRows.RowBatch
