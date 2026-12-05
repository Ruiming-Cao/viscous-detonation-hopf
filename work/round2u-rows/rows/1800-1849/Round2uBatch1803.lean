import Round2uBatch1803P0
import Round2uBatch1803P1
import Round2uBatch1803P2
import Round2uBatch1803P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1803S0N1536 : Budget r1803Packed 1803 r1803Den 0 1536 96 := @join r1803Packed 1803 r1803Den 0 768 768 48 48 r1803Part0 r1803Part1
private theorem r1803S1536N1172 : Budget r1803Packed 1803 r1803Den 1536 1172 502 := @join r1803Packed 1803 r1803Den 1536 768 404 477 25 r1803Part2 r1803Part3
private theorem r1803S0N2708 : Budget r1803Packed 1803 r1803Den 0 2708 598 := @join r1803Packed 1803 r1803Den 0 1536 1172 96 502 r1803S0N1536 r1803S1536N1172
theorem r1803 : (∑ j : Row, |coeff 1803 j|) ≤ 8/10^11 :=
  close_row 1803 (p:=r1803Packed) (d:=r1803Den) (b:=598) r1803Bits r1803Scale (by decide) r1803S0N2708
#print axioms r1803
end HopfSpec.MixedReport.FrozenRows.RowBatch
