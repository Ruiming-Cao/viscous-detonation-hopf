import Round2uBatch0058P0
import Round2uBatch0058P1
import Round2uBatch0058P2
import Round2uBatch0058P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0058S0N1536 : Budget r0058Packed 58 r0058Den 0 1536 4462 := @join r0058Packed 58 r0058Den 0 768 768 2167 2295 r0058Part0 r0058Part1
private theorem r0058S1536N1172 : Budget r0058Packed 58 r0058Den 1536 1172 2400 := @join r0058Packed 58 r0058Den 1536 768 404 2374 26 r0058Part2 r0058Part3
private theorem r0058S0N2708 : Budget r0058Packed 58 r0058Den 0 2708 6862 := @join r0058Packed 58 r0058Den 0 1536 1172 4462 2400 r0058S0N1536 r0058S1536N1172
theorem r0058 : (∑ j : Row, |coeff 58 j|) ≤ 8/10^11 :=
  close_row 58 (p:=r0058Packed) (d:=r0058Den) (b:=6862) r0058Bits r0058Scale (by decide) r0058S0N2708
#print axioms r0058
end HopfSpec.MixedReport.FrozenRows.RowBatch
