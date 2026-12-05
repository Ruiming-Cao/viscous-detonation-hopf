import Round2uBatch1264P0
import Round2uBatch1264P1
import Round2uBatch1264P2
import Round2uBatch1264P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1264S0N1536 : Budget r1264Packed 1264 r1264Den 0 1536 304 := @join r1264Packed 1264 r1264Den 0 768 768 48 256 r1264Part0 r1264Part1
private theorem r1264S1536N1172 : Budget r1264Packed 1264 r1264Den 1536 1172 602 := @join r1264Packed 1264 r1264Den 1536 768 404 577 25 r1264Part2 r1264Part3
private theorem r1264S0N2708 : Budget r1264Packed 1264 r1264Den 0 2708 906 := @join r1264Packed 1264 r1264Den 0 1536 1172 304 602 r1264S0N1536 r1264S1536N1172
theorem r1264 : (∑ j : Row, |coeff 1264 j|) ≤ 8/10^11 :=
  close_row 1264 (p:=r1264Packed) (d:=r1264Den) (b:=906) r1264Bits r1264Scale (by decide) r1264S0N2708
#print axioms r1264
end HopfSpec.MixedReport.FrozenRows.RowBatch
