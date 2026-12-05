import Round2uBatch2058P0
import Round2uBatch2058P1
import Round2uBatch2058P2
import Round2uBatch2058P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2058S0N1536 : Budget r2058Packed 2058 r2058Den 0 1536 96 := @join r2058Packed 2058 r2058Den 0 768 768 48 48 r2058Part0 r2058Part1
private theorem r2058S1536N1172 : Budget r2058Packed 2058 r2058Den 1536 1172 587 := @join r2058Packed 2058 r2058Den 1536 768 404 561 26 r2058Part2 r2058Part3
private theorem r2058S0N2708 : Budget r2058Packed 2058 r2058Den 0 2708 683 := @join r2058Packed 2058 r2058Den 0 1536 1172 96 587 r2058S0N1536 r2058S1536N1172
theorem r2058 : (∑ j : Row, |coeff 2058 j|) ≤ 8/10^11 :=
  close_row 2058 (p:=r2058Packed) (d:=r2058Den) (b:=683) r2058Bits r2058Scale (by decide) r2058S0N2708
#print axioms r2058
end HopfSpec.MixedReport.FrozenRows.RowBatch
