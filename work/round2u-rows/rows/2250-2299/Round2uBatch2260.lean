import Round2uBatch2260P0
import Round2uBatch2260P1
import Round2uBatch2260P2
import Round2uBatch2260P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2260S0N1536 : Budget r2260Packed 2260 r2260Den 0 1536 96 := @join r2260Packed 2260 r2260Den 0 768 768 48 48 r2260Part0 r2260Part1
private theorem r2260S1536N1172 : Budget r2260Packed 2260 r2260Den 1536 1172 107 := @join r2260Packed 2260 r2260Den 1536 768 404 70 37 r2260Part2 r2260Part3
private theorem r2260S0N2708 : Budget r2260Packed 2260 r2260Den 0 2708 203 := @join r2260Packed 2260 r2260Den 0 1536 1172 96 107 r2260S0N1536 r2260S1536N1172
theorem r2260 : (∑ j : Row, |coeff 2260 j|) ≤ 8/10^11 :=
  close_row 2260 (p:=r2260Packed) (d:=r2260Den) (b:=203) r2260Bits r2260Scale (by decide) r2260S0N2708
#print axioms r2260
end HopfSpec.MixedReport.FrozenRows.RowBatch
