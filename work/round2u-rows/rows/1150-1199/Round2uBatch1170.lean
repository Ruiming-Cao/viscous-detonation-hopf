import Round2uBatch1170P0
import Round2uBatch1170P1
import Round2uBatch1170P2
import Round2uBatch1170P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1170S0N1536 : Budget r1170Packed 1170 r1170Den 0 1536 1310 := @join r1170Packed 1170 r1170Den 0 768 768 48 1262 r1170Part0 r1170Part1
private theorem r1170S1536N1172 : Budget r1170Packed 1170 r1170Den 1536 1172 2279 := @join r1170Packed 1170 r1170Den 1536 768 404 2254 25 r1170Part2 r1170Part3
private theorem r1170S0N2708 : Budget r1170Packed 1170 r1170Den 0 2708 3589 := @join r1170Packed 1170 r1170Den 0 1536 1172 1310 2279 r1170S0N1536 r1170S1536N1172
theorem r1170 : (∑ j : Row, |coeff 1170 j|) ≤ 8/10^11 :=
  close_row 1170 (p:=r1170Packed) (d:=r1170Den) (b:=3589) r1170Bits r1170Scale (by decide) r1170S0N2708
#print axioms r1170
end HopfSpec.MixedReport.FrozenRows.RowBatch
