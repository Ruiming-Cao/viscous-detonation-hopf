import Round2uBatch1405P0
import Round2uBatch1405P1
import Round2uBatch1405P2
import Round2uBatch1405P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1405S0N1536 : Budget r1405Packed 1405 r1405Den 0 1536 360 := @join r1405Packed 1405 r1405Den 0 768 768 48 312 r1405Part0 r1405Part1
private theorem r1405S1536N1172 : Budget r1405Packed 1405 r1405Den 1536 1172 1367 := @join r1405Packed 1405 r1405Den 1536 768 404 1342 25 r1405Part2 r1405Part3
private theorem r1405S0N2708 : Budget r1405Packed 1405 r1405Den 0 2708 1727 := @join r1405Packed 1405 r1405Den 0 1536 1172 360 1367 r1405S0N1536 r1405S1536N1172
theorem r1405 : (∑ j : Row, |coeff 1405 j|) ≤ 8/10^11 :=
  close_row 1405 (p:=r1405Packed) (d:=r1405Den) (b:=1727) r1405Bits r1405Scale (by decide) r1405S0N2708
#print axioms r1405
end HopfSpec.MixedReport.FrozenRows.RowBatch
