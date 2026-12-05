import Round2uBatch1787P0
import Round2uBatch1787P1
import Round2uBatch1787P2
import Round2uBatch1787P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1787S0N1536 : Budget r1787Packed 1787 r1787Den 0 1536 96 := @join r1787Packed 1787 r1787Den 0 768 768 48 48 r1787Part0 r1787Part1
private theorem r1787S1536N1172 : Budget r1787Packed 1787 r1787Den 1536 1172 583 := @join r1787Packed 1787 r1787Den 1536 768 404 558 25 r1787Part2 r1787Part3
private theorem r1787S0N2708 : Budget r1787Packed 1787 r1787Den 0 2708 679 := @join r1787Packed 1787 r1787Den 0 1536 1172 96 583 r1787S0N1536 r1787S1536N1172
theorem r1787 : (∑ j : Row, |coeff 1787 j|) ≤ 8/10^11 :=
  close_row 1787 (p:=r1787Packed) (d:=r1787Den) (b:=679) r1787Bits r1787Scale (by decide) r1787S0N2708
#print axioms r1787
end HopfSpec.MixedReport.FrozenRows.RowBatch
