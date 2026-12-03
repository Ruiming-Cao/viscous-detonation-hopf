import Round2uBatch0312P0
import Round2uBatch0312P1
import Round2uBatch0312P2
import Round2uBatch0312P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0312S0N1536 : Budget r0312Packed 312 r0312Den 0 1536 914 := @join r0312Packed 312 r0312Den 0 768 768 352 562 r0312Part0 r0312Part1
private theorem r0312S1536N1172 : Budget r0312Packed 312 r0312Den 1536 1172 610 := @join r0312Packed 312 r0312Den 1536 768 404 585 25 r0312Part2 r0312Part3
private theorem r0312S0N2708 : Budget r0312Packed 312 r0312Den 0 2708 1524 := @join r0312Packed 312 r0312Den 0 1536 1172 914 610 r0312S0N1536 r0312S1536N1172
theorem r0312 : (∑ j : Row, |coeff 312 j|) ≤ 8/10^11 :=
  close_row 312 (p:=r0312Packed) (d:=r0312Den) (b:=1524) r0312Bits r0312Scale (by decide) r0312S0N2708
#print axioms r0312
end HopfSpec.MixedReport.FrozenRows.RowBatch
