import Round2uBatch1617P0
import Round2uBatch1617P1
import Round2uBatch1617P2
import Round2uBatch1617P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1617S0N1536 : Budget r1617Packed 1617 r1617Den 0 1536 96 := @join r1617Packed 1617 r1617Den 0 768 768 48 48 r1617Part0 r1617Part1
private theorem r1617S1536N1172 : Budget r1617Packed 1617 r1617Den 1536 1172 1208 := @join r1617Packed 1617 r1617Den 1536 768 404 1183 25 r1617Part2 r1617Part3
private theorem r1617S0N2708 : Budget r1617Packed 1617 r1617Den 0 2708 1304 := @join r1617Packed 1617 r1617Den 0 1536 1172 96 1208 r1617S0N1536 r1617S1536N1172
theorem r1617 : (∑ j : Row, |coeff 1617 j|) ≤ 8/10^11 :=
  close_row 1617 (p:=r1617Packed) (d:=r1617Den) (b:=1304) r1617Bits r1617Scale (by decide) r1617S0N2708
#print axioms r1617
end HopfSpec.MixedReport.FrozenRows.RowBatch
