import Round2uBatch0239P0
import Round2uBatch0239P1
import Round2uBatch0239P2
import Round2uBatch0239P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0239S0N1536 : Budget r0239Packed 239 r0239Den 0 1536 1309 := @join r0239Packed 239 r0239Den 0 768 768 560 749 r0239Part0 r0239Part1
private theorem r0239S1536N1172 : Budget r0239Packed 239 r0239Den 1536 1172 763 := @join r0239Packed 239 r0239Den 1536 768 404 738 25 r0239Part2 r0239Part3
private theorem r0239S0N2708 : Budget r0239Packed 239 r0239Den 0 2708 2072 := @join r0239Packed 239 r0239Den 0 1536 1172 1309 763 r0239S0N1536 r0239S1536N1172
theorem r0239 : (∑ j : Row, |coeff 239 j|) ≤ 8/10^11 :=
  close_row 239 (p:=r0239Packed) (d:=r0239Den) (b:=2072) r0239Bits r0239Scale (by decide) r0239S0N2708
#print axioms r0239
end HopfSpec.MixedReport.FrozenRows.RowBatch
