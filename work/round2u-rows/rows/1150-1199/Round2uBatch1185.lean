import Round2uBatch1185P0
import Round2uBatch1185P1
import Round2uBatch1185P2
import Round2uBatch1185P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1185S0N1536 : Budget r1185Packed 1185 r1185Den 0 1536 802 := @join r1185Packed 1185 r1185Den 0 768 768 48 754 r1185Part0 r1185Part1
private theorem r1185S1536N1172 : Budget r1185Packed 1185 r1185Den 1536 1172 1478 := @join r1185Packed 1185 r1185Den 1536 768 404 1453 25 r1185Part2 r1185Part3
private theorem r1185S0N2708 : Budget r1185Packed 1185 r1185Den 0 2708 2280 := @join r1185Packed 1185 r1185Den 0 1536 1172 802 1478 r1185S0N1536 r1185S1536N1172
theorem r1185 : (∑ j : Row, |coeff 1185 j|) ≤ 8/10^11 :=
  close_row 1185 (p:=r1185Packed) (d:=r1185Den) (b:=2280) r1185Bits r1185Scale (by decide) r1185S0N2708
#print axioms r1185
end HopfSpec.MixedReport.FrozenRows.RowBatch
