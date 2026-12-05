import Round2uBatch0916P0
import Round2uBatch0916P1
import Round2uBatch0916P2
import Round2uBatch0916P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0916S0N1536 : Budget r0916Packed 916 r0916Den 0 1536 551 := @join r0916Packed 916 r0916Den 0 768 768 48 503 r0916Part0 r0916Part1
private theorem r0916S1536N1172 : Budget r0916Packed 916 r0916Den 1536 1172 616 := @join r0916Packed 916 r0916Den 1536 768 404 591 25 r0916Part2 r0916Part3
private theorem r0916S0N2708 : Budget r0916Packed 916 r0916Den 0 2708 1167 := @join r0916Packed 916 r0916Den 0 1536 1172 551 616 r0916S0N1536 r0916S1536N1172
theorem r0916 : (∑ j : Row, |coeff 916 j|) ≤ 8/10^11 :=
  close_row 916 (p:=r0916Packed) (d:=r0916Den) (b:=1167) r0916Bits r0916Scale (by decide) r0916S0N2708
#print axioms r0916
end HopfSpec.MixedReport.FrozenRows.RowBatch
