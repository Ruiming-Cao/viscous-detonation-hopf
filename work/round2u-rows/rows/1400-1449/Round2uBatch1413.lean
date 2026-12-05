import Round2uBatch1413P0
import Round2uBatch1413P1
import Round2uBatch1413P2
import Round2uBatch1413P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1413S0N1536 : Budget r1413Packed 1413 r1413Den 0 1536 370 := @join r1413Packed 1413 r1413Den 0 768 768 48 322 r1413Part0 r1413Part1
private theorem r1413S1536N1172 : Budget r1413Packed 1413 r1413Den 1536 1172 1349 := @join r1413Packed 1413 r1413Den 1536 768 404 1324 25 r1413Part2 r1413Part3
private theorem r1413S0N2708 : Budget r1413Packed 1413 r1413Den 0 2708 1719 := @join r1413Packed 1413 r1413Den 0 1536 1172 370 1349 r1413S0N1536 r1413S1536N1172
theorem r1413 : (∑ j : Row, |coeff 1413 j|) ≤ 8/10^11 :=
  close_row 1413 (p:=r1413Packed) (d:=r1413Den) (b:=1719) r1413Bits r1413Scale (by decide) r1413S0N2708
#print axioms r1413
end HopfSpec.MixedReport.FrozenRows.RowBatch
