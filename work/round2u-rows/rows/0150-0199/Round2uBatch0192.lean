import Round2uBatch0192P0
import Round2uBatch0192P1
import Round2uBatch0192P2
import Round2uBatch0192P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0192S0N1536 : Budget r0192Packed 192 r0192Den 0 1536 1012 := @join r0192Packed 192 r0192Den 0 768 768 420 592 r0192Part0 r0192Part1
private theorem r0192S1536N1172 : Budget r0192Packed 192 r0192Den 1536 1172 588 := @join r0192Packed 192 r0192Den 1536 768 404 563 25 r0192Part2 r0192Part3
private theorem r0192S0N2708 : Budget r0192Packed 192 r0192Den 0 2708 1600 := @join r0192Packed 192 r0192Den 0 1536 1172 1012 588 r0192S0N1536 r0192S1536N1172
theorem r0192 : (∑ j : Row, |coeff 192 j|) ≤ 8/10^11 :=
  close_row 192 (p:=r0192Packed) (d:=r0192Den) (b:=1600) r0192Bits r0192Scale (by decide) r0192S0N2708
#print axioms r0192
end HopfSpec.MixedReport.FrozenRows.RowBatch
