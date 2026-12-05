import Round2uBatch1829P0
import Round2uBatch1829P1
import Round2uBatch1829P2
import Round2uBatch1829P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1829S0N1536 : Budget r1829Packed 1829 r1829Den 0 1536 96 := @join r1829Packed 1829 r1829Den 0 768 768 48 48 r1829Part0 r1829Part1
private theorem r1829S1536N1172 : Budget r1829Packed 1829 r1829Den 1536 1172 828 := @join r1829Packed 1829 r1829Den 1536 768 404 803 25 r1829Part2 r1829Part3
private theorem r1829S0N2708 : Budget r1829Packed 1829 r1829Den 0 2708 924 := @join r1829Packed 1829 r1829Den 0 1536 1172 96 828 r1829S0N1536 r1829S1536N1172
theorem r1829 : (∑ j : Row, |coeff 1829 j|) ≤ 8/10^11 :=
  close_row 1829 (p:=r1829Packed) (d:=r1829Den) (b:=924) r1829Bits r1829Scale (by decide) r1829S0N2708
#print axioms r1829
end HopfSpec.MixedReport.FrozenRows.RowBatch
