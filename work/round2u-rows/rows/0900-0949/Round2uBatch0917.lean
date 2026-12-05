import Round2uBatch0917P0
import Round2uBatch0917P1
import Round2uBatch0917P2
import Round2uBatch0917P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0917S0N1536 : Budget r0917Packed 917 r0917Den 0 1536 1138 := @join r0917Packed 917 r0917Den 0 768 768 48 1090 r0917Part0 r0917Part1
private theorem r0917S1536N1172 : Budget r0917Packed 917 r0917Den 1536 1172 1366 := @join r0917Packed 917 r0917Den 1536 768 404 1341 25 r0917Part2 r0917Part3
private theorem r0917S0N2708 : Budget r0917Packed 917 r0917Den 0 2708 2504 := @join r0917Packed 917 r0917Den 0 1536 1172 1138 1366 r0917S0N1536 r0917S1536N1172
theorem r0917 : (∑ j : Row, |coeff 917 j|) ≤ 8/10^11 :=
  close_row 917 (p:=r0917Packed) (d:=r0917Den) (b:=2504) r0917Bits r0917Scale (by decide) r0917S0N2708
#print axioms r0917
end HopfSpec.MixedReport.FrozenRows.RowBatch
