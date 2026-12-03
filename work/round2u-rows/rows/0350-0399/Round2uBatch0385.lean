import Round2uBatch0385P0
import Round2uBatch0385P1
import Round2uBatch0385P2
import Round2uBatch0385P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0385S0N1536 : Budget r0385Packed 385 r0385Den 0 1536 1925 := @join r0385Packed 385 r0385Den 0 768 768 677 1248 r0385Part0 r0385Part1
private theorem r0385S1536N1172 : Budget r0385Packed 385 r0385Den 1536 1172 1350 := @join r0385Packed 385 r0385Den 1536 768 404 1325 25 r0385Part2 r0385Part3
private theorem r0385S0N2708 : Budget r0385Packed 385 r0385Den 0 2708 3275 := @join r0385Packed 385 r0385Den 0 1536 1172 1925 1350 r0385S0N1536 r0385S1536N1172
theorem r0385 : (∑ j : Row, |coeff 385 j|) ≤ 8/10^11 :=
  close_row 385 (p:=r0385Packed) (d:=r0385Den) (b:=3275) r0385Bits r0385Scale (by decide) r0385S0N2708
#print axioms r0385
end HopfSpec.MixedReport.FrozenRows.RowBatch
