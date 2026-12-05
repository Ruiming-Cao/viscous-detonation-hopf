import Round2uBatch1385P0
import Round2uBatch1385P1
import Round2uBatch1385P2
import Round2uBatch1385P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1385S0N1536 : Budget r1385Packed 1385 r1385Den 0 1536 374 := @join r1385Packed 1385 r1385Den 0 768 768 48 326 r1385Part0 r1385Part1
private theorem r1385S1536N1172 : Budget r1385Packed 1385 r1385Den 1536 1172 1335 := @join r1385Packed 1385 r1385Den 1536 768 404 1310 25 r1385Part2 r1385Part3
private theorem r1385S0N2708 : Budget r1385Packed 1385 r1385Den 0 2708 1709 := @join r1385Packed 1385 r1385Den 0 1536 1172 374 1335 r1385S0N1536 r1385S1536N1172
theorem r1385 : (∑ j : Row, |coeff 1385 j|) ≤ 8/10^11 :=
  close_row 1385 (p:=r1385Packed) (d:=r1385Den) (b:=1709) r1385Bits r1385Scale (by decide) r1385S0N2708
#print axioms r1385
end HopfSpec.MixedReport.FrozenRows.RowBatch
