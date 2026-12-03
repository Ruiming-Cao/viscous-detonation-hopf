import Round2uBatch0413P0
import Round2uBatch0413P1
import Round2uBatch0413P2
import Round2uBatch0413P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0413S0N1536 : Budget r0413Packed 413 r0413Den 0 1536 2021 := @join r0413Packed 413 r0413Den 0 768 768 635 1386 r0413Part0 r0413Part1
private theorem r0413S1536N1172 : Budget r0413Packed 413 r0413Den 1536 1172 1327 := @join r0413Packed 413 r0413Den 1536 768 404 1302 25 r0413Part2 r0413Part3
private theorem r0413S0N2708 : Budget r0413Packed 413 r0413Den 0 2708 3348 := @join r0413Packed 413 r0413Den 0 1536 1172 2021 1327 r0413S0N1536 r0413S1536N1172
theorem r0413 : (∑ j : Row, |coeff 413 j|) ≤ 8/10^11 :=
  close_row 413 (p:=r0413Packed) (d:=r0413Den) (b:=3348) r0413Bits r0413Scale (by decide) r0413S0N2708
#print axioms r0413
end HopfSpec.MixedReport.FrozenRows.RowBatch
