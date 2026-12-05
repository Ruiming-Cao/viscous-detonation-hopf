import Round2uBatch2312P0
import Round2uBatch2312P1
import Round2uBatch2312P2
import Round2uBatch2312P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2312S0N1536 : Budget r2312Packed 2312 r2312Den 0 1536 96 := @join r2312Packed 2312 r2312Den 0 768 768 48 48 r2312Part0 r2312Part1
private theorem r2312S1536N1172 : Budget r2312Packed 2312 r2312Den 1536 1172 152 := @join r2312Packed 2312 r2312Den 1536 768 404 48 104 r2312Part2 r2312Part3
private theorem r2312S0N2708 : Budget r2312Packed 2312 r2312Den 0 2708 248 := @join r2312Packed 2312 r2312Den 0 1536 1172 96 152 r2312S0N1536 r2312S1536N1172
theorem r2312 : (∑ j : Row, |coeff 2312 j|) ≤ 8/10^11 :=
  close_row 2312 (p:=r2312Packed) (d:=r2312Den) (b:=248) r2312Bits r2312Scale (by decide) r2312S0N2708
#print axioms r2312
end HopfSpec.MixedReport.FrozenRows.RowBatch
