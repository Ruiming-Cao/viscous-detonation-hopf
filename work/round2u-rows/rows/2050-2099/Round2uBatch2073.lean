import Round2uBatch2073P0
import Round2uBatch2073P1
import Round2uBatch2073P2
import Round2uBatch2073P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2073S0N1536 : Budget r2073Packed 2073 r2073Den 0 1536 96 := @join r2073Packed 2073 r2073Den 0 768 768 48 48 r2073Part0 r2073Part1
private theorem r2073S1536N1172 : Budget r2073Packed 2073 r2073Den 1536 1172 334 := @join r2073Packed 2073 r2073Den 1536 768 404 309 25 r2073Part2 r2073Part3
private theorem r2073S0N2708 : Budget r2073Packed 2073 r2073Den 0 2708 430 := @join r2073Packed 2073 r2073Den 0 1536 1172 96 334 r2073S0N1536 r2073S1536N1172
theorem r2073 : (∑ j : Row, |coeff 2073 j|) ≤ 8/10^11 :=
  close_row 2073 (p:=r2073Packed) (d:=r2073Den) (b:=430) r2073Bits r2073Scale (by decide) r2073S0N2708
#print axioms r2073
end HopfSpec.MixedReport.FrozenRows.RowBatch
