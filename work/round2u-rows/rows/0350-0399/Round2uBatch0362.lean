import Round2uBatch0362P0
import Round2uBatch0362P1
import Round2uBatch0362P2
import Round2uBatch0362P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0362S0N1536 : Budget r0362Packed 362 r0362Den 0 1536 3648 := @join r0362Packed 362 r0362Den 0 768 768 1242 2406 r0362Part0 r0362Part1
private theorem r0362S1536N1172 : Budget r0362Packed 362 r0362Den 1536 1172 2423 := @join r0362Packed 362 r0362Den 1536 768 404 2396 27 r0362Part2 r0362Part3
private theorem r0362S0N2708 : Budget r0362Packed 362 r0362Den 0 2708 6071 := @join r0362Packed 362 r0362Den 0 1536 1172 3648 2423 r0362S0N1536 r0362S1536N1172
theorem r0362 : (∑ j : Row, |coeff 362 j|) ≤ 8/10^11 :=
  close_row 362 (p:=r0362Packed) (d:=r0362Den) (b:=6071) r0362Bits r0362Scale (by decide) r0362S0N2708
#print axioms r0362
end HopfSpec.MixedReport.FrozenRows.RowBatch
