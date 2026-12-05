import Round2uBatch1567P0
import Round2uBatch1567P1
import Round2uBatch1567P2
import Round2uBatch1567P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1567S0N1536 : Budget r1567Packed 1567 r1567Den 0 1536 96 := @join r1567Packed 1567 r1567Den 0 768 768 48 48 r1567Part0 r1567Part1
private theorem r1567S1536N1172 : Budget r1567Packed 1567 r1567Den 1536 1172 786 := @join r1567Packed 1567 r1567Den 1536 768 404 761 25 r1567Part2 r1567Part3
private theorem r1567S0N2708 : Budget r1567Packed 1567 r1567Den 0 2708 882 := @join r1567Packed 1567 r1567Den 0 1536 1172 96 786 r1567S0N1536 r1567S1536N1172
theorem r1567 : (∑ j : Row, |coeff 1567 j|) ≤ 8/10^11 :=
  close_row 1567 (p:=r1567Packed) (d:=r1567Den) (b:=882) r1567Bits r1567Scale (by decide) r1567S0N2708
#print axioms r1567
end HopfSpec.MixedReport.FrozenRows.RowBatch
