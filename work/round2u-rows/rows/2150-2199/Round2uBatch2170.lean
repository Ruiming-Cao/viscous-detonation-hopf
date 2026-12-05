import Round2uBatch2170P0
import Round2uBatch2170P1
import Round2uBatch2170P2
import Round2uBatch2170P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2170S0N1536 : Budget r2170Packed 2170 r2170Den 0 1536 96 := @join r2170Packed 2170 r2170Den 0 768 768 48 48 r2170Part0 r2170Part1
private theorem r2170S1536N1172 : Budget r2170Packed 2170 r2170Den 1536 1172 225 := @join r2170Packed 2170 r2170Den 1536 768 404 200 25 r2170Part2 r2170Part3
private theorem r2170S0N2708 : Budget r2170Packed 2170 r2170Den 0 2708 321 := @join r2170Packed 2170 r2170Den 0 1536 1172 96 225 r2170S0N1536 r2170S1536N1172
theorem r2170 : (∑ j : Row, |coeff 2170 j|) ≤ 8/10^11 :=
  close_row 2170 (p:=r2170Packed) (d:=r2170Den) (b:=321) r2170Bits r2170Scale (by decide) r2170S0N2708
#print axioms r2170
end HopfSpec.MixedReport.FrozenRows.RowBatch
