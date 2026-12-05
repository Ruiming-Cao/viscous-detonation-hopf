import Round2uBatch1831P0
import Round2uBatch1831P1
import Round2uBatch1831P2
import Round2uBatch1831P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1831S0N1536 : Budget r1831Packed 1831 r1831Den 0 1536 96 := @join r1831Packed 1831 r1831Den 0 768 768 48 48 r1831Part0 r1831Part1
private theorem r1831S1536N1172 : Budget r1831Packed 1831 r1831Den 1536 1172 520 := @join r1831Packed 1831 r1831Den 1536 768 404 495 25 r1831Part2 r1831Part3
private theorem r1831S0N2708 : Budget r1831Packed 1831 r1831Den 0 2708 616 := @join r1831Packed 1831 r1831Den 0 1536 1172 96 520 r1831S0N1536 r1831S1536N1172
theorem r1831 : (∑ j : Row, |coeff 1831 j|) ≤ 8/10^11 :=
  close_row 1831 (p:=r1831Packed) (d:=r1831Den) (b:=616) r1831Bits r1831Scale (by decide) r1831S0N2708
#print axioms r1831
end HopfSpec.MixedReport.FrozenRows.RowBatch
