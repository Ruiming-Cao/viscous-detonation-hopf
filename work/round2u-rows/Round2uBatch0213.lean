import Round2uBatch0213P0
import Round2uBatch0213P1
import Round2uBatch0213P2
import Round2uBatch0213P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0213S0N1536 : Budget r0213Packed 213 r0213Den 0 1536 2349 := @join r0213Packed 213 r0213Den 0 768 768 944 1405 r0213Part0 r0213Part1
private theorem r0213S1536N1172 : Budget r0213Packed 213 r0213Den 1536 1172 1428 := @join r0213Packed 213 r0213Den 1536 768 404 1403 25 r0213Part2 r0213Part3
private theorem r0213S0N2708 : Budget r0213Packed 213 r0213Den 0 2708 3777 := @join r0213Packed 213 r0213Den 0 1536 1172 2349 1428 r0213S0N1536 r0213S1536N1172
theorem r0213 : (∑ j : Row, |coeff 213 j|) ≤ 8/10^11 :=
  close_row 213 (p:=r0213Packed) (d:=r0213Den) (b:=3777) r0213Bits r0213Scale (by decide) r0213S0N2708
#print axioms r0213
end HopfSpec.MixedReport.FrozenRows.RowBatch
