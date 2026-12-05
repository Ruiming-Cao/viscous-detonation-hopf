import Round2uBatch1585P0
import Round2uBatch1585P1
import Round2uBatch1585P2
import Round2uBatch1585P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1585S0N1536 : Budget r1585Packed 1585 r1585Den 0 1536 96 := @join r1585Packed 1585 r1585Den 0 768 768 48 48 r1585Part0 r1585Part1
private theorem r1585S1536N1172 : Budget r1585Packed 1585 r1585Den 1536 1172 1285 := @join r1585Packed 1585 r1585Den 1536 768 404 1260 25 r1585Part2 r1585Part3
private theorem r1585S0N2708 : Budget r1585Packed 1585 r1585Den 0 2708 1381 := @join r1585Packed 1585 r1585Den 0 1536 1172 96 1285 r1585S0N1536 r1585S1536N1172
theorem r1585 : (∑ j : Row, |coeff 1585 j|) ≤ 8/10^11 :=
  close_row 1585 (p:=r1585Packed) (d:=r1585Den) (b:=1381) r1585Bits r1585Scale (by decide) r1585S0N2708
#print axioms r1585
end HopfSpec.MixedReport.FrozenRows.RowBatch
