import Round2uBatch1633P0
import Round2uBatch1633P1
import Round2uBatch1633P2
import Round2uBatch1633P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1633S0N1536 : Budget r1633Packed 1633 r1633Den 0 1536 96 := @join r1633Packed 1633 r1633Den 0 768 768 48 48 r1633Part0 r1633Part1
private theorem r1633S1536N1172 : Budget r1633Packed 1633 r1633Den 1536 1172 1150 := @join r1633Packed 1633 r1633Den 1536 768 404 1125 25 r1633Part2 r1633Part3
private theorem r1633S0N2708 : Budget r1633Packed 1633 r1633Den 0 2708 1246 := @join r1633Packed 1633 r1633Den 0 1536 1172 96 1150 r1633S0N1536 r1633S1536N1172
theorem r1633 : (∑ j : Row, |coeff 1633 j|) ≤ 8/10^11 :=
  close_row 1633 (p:=r1633Packed) (d:=r1633Den) (b:=1246) r1633Bits r1633Scale (by decide) r1633S0N2708
#print axioms r1633
end HopfSpec.MixedReport.FrozenRows.RowBatch
