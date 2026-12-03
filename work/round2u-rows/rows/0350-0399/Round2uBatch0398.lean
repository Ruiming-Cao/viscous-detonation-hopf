import Round2uBatch0398P0
import Round2uBatch0398P1
import Round2uBatch0398P2
import Round2uBatch0398P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0398S0N1536 : Budget r0398Packed 398 r0398Den 0 1536 3548 := @join r0398Packed 398 r0398Den 0 768 768 1169 2379 r0398Part0 r0398Part1
private theorem r0398S1536N1172 : Budget r0398Packed 398 r0398Den 1536 1172 2243 := @join r0398Packed 398 r0398Den 1536 768 404 2218 25 r0398Part2 r0398Part3
private theorem r0398S0N2708 : Budget r0398Packed 398 r0398Den 0 2708 5791 := @join r0398Packed 398 r0398Den 0 1536 1172 3548 2243 r0398S0N1536 r0398S1536N1172
theorem r0398 : (∑ j : Row, |coeff 398 j|) ≤ 8/10^11 :=
  close_row 398 (p:=r0398Packed) (d:=r0398Den) (b:=5791) r0398Bits r0398Scale (by decide) r0398S0N2708
#print axioms r0398
end HopfSpec.MixedReport.FrozenRows.RowBatch
