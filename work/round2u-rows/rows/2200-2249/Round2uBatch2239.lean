import Round2uBatch2239P0
import Round2uBatch2239P1
import Round2uBatch2239P2
import Round2uBatch2239P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2239S0N1536 : Budget r2239Packed 2239 r2239Den 0 1536 96 := @join r2239Packed 2239 r2239Den 0 768 768 48 48 r2239Part0 r2239Part1
private theorem r2239S1536N1172 : Budget r2239Packed 2239 r2239Den 1536 1172 164 := @join r2239Packed 2239 r2239Den 1536 768 404 133 31 r2239Part2 r2239Part3
private theorem r2239S0N2708 : Budget r2239Packed 2239 r2239Den 0 2708 260 := @join r2239Packed 2239 r2239Den 0 1536 1172 96 164 r2239S0N1536 r2239S1536N1172
theorem r2239 : (∑ j : Row, |coeff 2239 j|) ≤ 8/10^11 :=
  close_row 2239 (p:=r2239Packed) (d:=r2239Den) (b:=260) r2239Bits r2239Scale (by decide) r2239S0N2708
#print axioms r2239
end HopfSpec.MixedReport.FrozenRows.RowBatch
