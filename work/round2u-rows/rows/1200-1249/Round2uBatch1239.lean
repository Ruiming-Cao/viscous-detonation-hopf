import Round2uBatch1239P0
import Round2uBatch1239P1
import Round2uBatch1239P2
import Round2uBatch1239P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1239S0N1536 : Budget r1239Packed 1239 r1239Den 0 1536 418 := @join r1239Packed 1239 r1239Den 0 768 768 48 370 r1239Part0 r1239Part1
private theorem r1239S1536N1172 : Budget r1239Packed 1239 r1239Den 1536 1172 796 := @join r1239Packed 1239 r1239Den 1536 768 404 771 25 r1239Part2 r1239Part3
private theorem r1239S0N2708 : Budget r1239Packed 1239 r1239Den 0 2708 1214 := @join r1239Packed 1239 r1239Den 0 1536 1172 418 796 r1239S0N1536 r1239S1536N1172
theorem r1239 : (∑ j : Row, |coeff 1239 j|) ≤ 8/10^11 :=
  close_row 1239 (p:=r1239Packed) (d:=r1239Den) (b:=1214) r1239Bits r1239Scale (by decide) r1239S0N2708
#print axioms r1239
end HopfSpec.MixedReport.FrozenRows.RowBatch
