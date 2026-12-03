import Round2uBatch0268P0
import Round2uBatch0268P1
import Round2uBatch0268P2
import Round2uBatch0268P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0268S0N1536 : Budget r0268Packed 268 r0268Den 0 1536 962 := @join r0268Packed 268 r0268Den 0 768 768 379 583 r0268Part0 r0268Part1
private theorem r0268S1536N1172 : Budget r0268Packed 268 r0268Den 1536 1172 591 := @join r0268Packed 268 r0268Den 1536 768 404 566 25 r0268Part2 r0268Part3
private theorem r0268S0N2708 : Budget r0268Packed 268 r0268Den 0 2708 1553 := @join r0268Packed 268 r0268Den 0 1536 1172 962 591 r0268S0N1536 r0268S1536N1172
theorem r0268 : (∑ j : Row, |coeff 268 j|) ≤ 8/10^11 :=
  close_row 268 (p:=r0268Packed) (d:=r0268Den) (b:=1553) r0268Bits r0268Scale (by decide) r0268S0N2708
#print axioms r0268
end HopfSpec.MixedReport.FrozenRows.RowBatch
