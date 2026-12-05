import Round2uBatch1329P0
import Round2uBatch1329P1
import Round2uBatch1329P2
import Round2uBatch1329P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1329S0N1536 : Budget r1329Packed 1329 r1329Den 0 1536 502 := @join r1329Packed 1329 r1329Den 0 768 768 48 454 r1329Part0 r1329Part1
private theorem r1329S1536N1172 : Budget r1329Packed 1329 r1329Den 1536 1172 1312 := @join r1329Packed 1329 r1329Den 1536 768 404 1287 25 r1329Part2 r1329Part3
private theorem r1329S0N2708 : Budget r1329Packed 1329 r1329Den 0 2708 1814 := @join r1329Packed 1329 r1329Den 0 1536 1172 502 1312 r1329S0N1536 r1329S1536N1172
theorem r1329 : (∑ j : Row, |coeff 1329 j|) ≤ 8/10^11 :=
  close_row 1329 (p:=r1329Packed) (d:=r1329Den) (b:=1814) r1329Bits r1329Scale (by decide) r1329S0N2708
#print axioms r1329
end HopfSpec.MixedReport.FrozenRows.RowBatch
