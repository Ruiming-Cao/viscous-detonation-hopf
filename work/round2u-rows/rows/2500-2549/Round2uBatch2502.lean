import Round2uBatch2502P0
import Round2uBatch2502P1
import Round2uBatch2502P2
import Round2uBatch2502P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2502S0N1536 : Budget r2502Packed 2502 r2502Den 0 1536 96 := @join r2502Packed 2502 r2502Den 0 768 768 48 48 r2502Part0 r2502Part1
private theorem r2502S1536N1172 : Budget r2502Packed 2502 r2502Den 1536 1172 6054 := @join r2502Packed 2502 r2502Den 1536 768 404 48 6006 r2502Part2 r2502Part3
private theorem r2502S0N2708 : Budget r2502Packed 2502 r2502Den 0 2708 6150 := @join r2502Packed 2502 r2502Den 0 1536 1172 96 6054 r2502S0N1536 r2502S1536N1172
theorem r2502 : (∑ j : Row, |coeff 2502 j|) ≤ 8/10^11 :=
  close_row 2502 (p:=r2502Packed) (d:=r2502Den) (b:=6150) r2502Bits r2502Scale (by decide) r2502S0N2708
#print axioms r2502
end HopfSpec.MixedReport.FrozenRows.RowBatch
