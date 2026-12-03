import Round2uBatch0366P0
import Round2uBatch0366P1
import Round2uBatch0366P2
import Round2uBatch0366P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0366S0N1536 : Budget r0366Packed 366 r0366Den 0 1536 3517 := @join r0366Packed 366 r0366Den 0 768 768 1240 2277 r0366Part0 r0366Part1
private theorem r0366S1536N1172 : Budget r0366Packed 366 r0366Den 1536 1172 2436 := @join r0366Packed 366 r0366Den 1536 768 404 2410 26 r0366Part2 r0366Part3
private theorem r0366S0N2708 : Budget r0366Packed 366 r0366Den 0 2708 5953 := @join r0366Packed 366 r0366Den 0 1536 1172 3517 2436 r0366S0N1536 r0366S1536N1172
theorem r0366 : (∑ j : Row, |coeff 366 j|) ≤ 8/10^11 :=
  close_row 366 (p:=r0366Packed) (d:=r0366Den) (b:=5953) r0366Bits r0366Scale (by decide) r0366S0N2708
#print axioms r0366
end HopfSpec.MixedReport.FrozenRows.RowBatch
