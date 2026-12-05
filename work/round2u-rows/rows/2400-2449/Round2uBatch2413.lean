import Round2uBatch2413P0
import Round2uBatch2413P1
import Round2uBatch2413P2
import Round2uBatch2413P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2413S0N1536 : Budget r2413Packed 2413 r2413Den 0 1536 96 := @join r2413Packed 2413 r2413Den 0 768 768 48 48 r2413Part0 r2413Part1
private theorem r2413S1536N1172 : Budget r2413Packed 2413 r2413Den 1536 1172 1407 := @join r2413Packed 2413 r2413Den 1536 768 404 48 1359 r2413Part2 r2413Part3
private theorem r2413S0N2708 : Budget r2413Packed 2413 r2413Den 0 2708 1503 := @join r2413Packed 2413 r2413Den 0 1536 1172 96 1407 r2413S0N1536 r2413S1536N1172
theorem r2413 : (∑ j : Row, |coeff 2413 j|) ≤ 8/10^11 :=
  close_row 2413 (p:=r2413Packed) (d:=r2413Den) (b:=1503) r2413Bits r2413Scale (by decide) r2413S0N2708
#print axioms r2413
end HopfSpec.MixedReport.FrozenRows.RowBatch
