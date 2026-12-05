import Round2uBatch2458P0
import Round2uBatch2458P1
import Round2uBatch2458P2
import Round2uBatch2458P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2458S0N1536 : Budget r2458Packed 2458 r2458Den 0 1536 96 := @join r2458Packed 2458 r2458Den 0 768 768 48 48 r2458Part0 r2458Part1
private theorem r2458S1536N1172 : Budget r2458Packed 2458 r2458Den 1536 1172 4827 := @join r2458Packed 2458 r2458Den 1536 768 404 48 4779 r2458Part2 r2458Part3
private theorem r2458S0N2708 : Budget r2458Packed 2458 r2458Den 0 2708 4923 := @join r2458Packed 2458 r2458Den 0 1536 1172 96 4827 r2458S0N1536 r2458S1536N1172
theorem r2458 : (∑ j : Row, |coeff 2458 j|) ≤ 8/10^11 :=
  close_row 2458 (p:=r2458Packed) (d:=r2458Den) (b:=4923) r2458Bits r2458Scale (by decide) r2458S0N2708
#print axioms r2458
end HopfSpec.MixedReport.FrozenRows.RowBatch
