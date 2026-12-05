import Round2uBatch1480P0
import Round2uBatch1480P1
import Round2uBatch1480P2
import Round2uBatch1480P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1480S0N1536 : Budget r1480Packed 1480 r1480Den 0 1536 141 := @join r1480Packed 1480 r1480Den 0 768 768 48 93 r1480Part0 r1480Part1
private theorem r1480S1536N1172 : Budget r1480Packed 1480 r1480Den 1536 1172 593 := @join r1480Packed 1480 r1480Den 1536 768 404 568 25 r1480Part2 r1480Part3
private theorem r1480S0N2708 : Budget r1480Packed 1480 r1480Den 0 2708 734 := @join r1480Packed 1480 r1480Den 0 1536 1172 141 593 r1480S0N1536 r1480S1536N1172
theorem r1480 : (∑ j : Row, |coeff 1480 j|) ≤ 8/10^11 :=
  close_row 1480 (p:=r1480Packed) (d:=r1480Den) (b:=734) r1480Bits r1480Scale (by decide) r1480S0N2708
#print axioms r1480
end HopfSpec.MixedReport.FrozenRows.RowBatch
