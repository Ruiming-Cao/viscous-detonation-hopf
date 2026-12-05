import Round2uBatch1312P0
import Round2uBatch1312P1
import Round2uBatch1312P2
import Round2uBatch1312P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1312S0N1536 : Budget r1312Packed 1312 r1312Den 0 1536 270 := @join r1312Packed 1312 r1312Den 0 768 768 48 222 r1312Part0 r1312Part1
private theorem r1312S1536N1172 : Budget r1312Packed 1312 r1312Den 1536 1172 578 := @join r1312Packed 1312 r1312Den 1536 768 404 553 25 r1312Part2 r1312Part3
private theorem r1312S0N2708 : Budget r1312Packed 1312 r1312Den 0 2708 848 := @join r1312Packed 1312 r1312Den 0 1536 1172 270 578 r1312S0N1536 r1312S1536N1172
theorem r1312 : (∑ j : Row, |coeff 1312 j|) ≤ 8/10^11 :=
  close_row 1312 (p:=r1312Packed) (d:=r1312Den) (b:=848) r1312Bits r1312Scale (by decide) r1312S0N2708
#print axioms r1312
end HopfSpec.MixedReport.FrozenRows.RowBatch
