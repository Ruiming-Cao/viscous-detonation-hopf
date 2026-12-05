import Round2uBatch1589P0
import Round2uBatch1589P1
import Round2uBatch1589P2
import Round2uBatch1589P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1589S0N1536 : Budget r1589Packed 1589 r1589Den 0 1536 96 := @join r1589Packed 1589 r1589Den 0 768 768 48 48 r1589Part0 r1589Part1
private theorem r1589S1536N1172 : Budget r1589Packed 1589 r1589Den 1536 1172 1272 := @join r1589Packed 1589 r1589Den 1536 768 404 1247 25 r1589Part2 r1589Part3
private theorem r1589S0N2708 : Budget r1589Packed 1589 r1589Den 0 2708 1368 := @join r1589Packed 1589 r1589Den 0 1536 1172 96 1272 r1589S0N1536 r1589S1536N1172
theorem r1589 : (∑ j : Row, |coeff 1589 j|) ≤ 8/10^11 :=
  close_row 1589 (p:=r1589Packed) (d:=r1589Den) (b:=1368) r1589Bits r1589Scale (by decide) r1589S0N2708
#print axioms r1589
end HopfSpec.MixedReport.FrozenRows.RowBatch
