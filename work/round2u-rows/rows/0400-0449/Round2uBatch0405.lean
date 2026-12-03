import Round2uBatch0405P0
import Round2uBatch0405P1
import Round2uBatch0405P2
import Round2uBatch0405P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0405S0N1536 : Budget r0405Packed 405 r0405Den 0 1536 1941 := @join r0405Packed 405 r0405Den 0 768 768 646 1295 r0405Part0 r0405Part1
private theorem r0405S1536N1172 : Budget r0405Packed 405 r0405Den 1536 1172 1329 := @join r0405Packed 405 r0405Den 1536 768 404 1304 25 r0405Part2 r0405Part3
private theorem r0405S0N2708 : Budget r0405Packed 405 r0405Den 0 2708 3270 := @join r0405Packed 405 r0405Den 0 1536 1172 1941 1329 r0405S0N1536 r0405S1536N1172
theorem r0405 : (∑ j : Row, |coeff 405 j|) ≤ 8/10^11 :=
  close_row 405 (p:=r0405Packed) (d:=r0405Den) (b:=3270) r0405Bits r0405Scale (by decide) r0405S0N2708
#print axioms r0405
end HopfSpec.MixedReport.FrozenRows.RowBatch
