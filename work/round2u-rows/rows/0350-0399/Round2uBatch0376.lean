import Round2uBatch0376P0
import Round2uBatch0376P1
import Round2uBatch0376P2
import Round2uBatch0376P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0376S0N1536 : Budget r0376Packed 376 r0376Den 0 1536 869 := @join r0376Packed 376 r0376Den 0 768 768 308 561 r0376Part0 r0376Part1
private theorem r0376S1536N1172 : Budget r0376Packed 376 r0376Den 1536 1172 613 := @join r0376Packed 376 r0376Den 1536 768 404 588 25 r0376Part2 r0376Part3
private theorem r0376S0N2708 : Budget r0376Packed 376 r0376Den 0 2708 1482 := @join r0376Packed 376 r0376Den 0 1536 1172 869 613 r0376S0N1536 r0376S1536N1172
theorem r0376 : (∑ j : Row, |coeff 376 j|) ≤ 8/10^11 :=
  close_row 376 (p:=r0376Packed) (d:=r0376Den) (b:=1482) r0376Bits r0376Scale (by decide) r0376S0N2708
#print axioms r0376
end HopfSpec.MixedReport.FrozenRows.RowBatch
