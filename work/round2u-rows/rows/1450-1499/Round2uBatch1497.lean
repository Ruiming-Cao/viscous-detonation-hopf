import Round2uBatch1497P0
import Round2uBatch1497P1
import Round2uBatch1497P2
import Round2uBatch1497P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1497S0N1536 : Budget r1497Packed 1497 r1497Den 0 1536 168 := @join r1497Packed 1497 r1497Den 0 768 768 48 120 r1497Part0 r1497Part1
private theorem r1497S1536N1172 : Budget r1497Packed 1497 r1497Den 1536 1172 1451 := @join r1497Packed 1497 r1497Den 1536 768 404 1426 25 r1497Part2 r1497Part3
private theorem r1497S0N2708 : Budget r1497Packed 1497 r1497Den 0 2708 1619 := @join r1497Packed 1497 r1497Den 0 1536 1172 168 1451 r1497S0N1536 r1497S1536N1172
theorem r1497 : (∑ j : Row, |coeff 1497 j|) ≤ 8/10^11 :=
  close_row 1497 (p:=r1497Packed) (d:=r1497Den) (b:=1619) r1497Bits r1497Scale (by decide) r1497S0N2708
#print axioms r1497
end HopfSpec.MixedReport.FrozenRows.RowBatch
