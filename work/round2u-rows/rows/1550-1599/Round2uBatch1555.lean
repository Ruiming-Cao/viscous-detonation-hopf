import Round2uBatch1555P0
import Round2uBatch1555P1
import Round2uBatch1555P2
import Round2uBatch1555P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1555S0N1536 : Budget r1555Packed 1555 r1555Den 0 1536 99 := @join r1555Packed 1555 r1555Den 0 768 768 48 51 r1555Part0 r1555Part1
private theorem r1555S1536N1172 : Budget r1555Packed 1555 r1555Den 1536 1172 823 := @join r1555Packed 1555 r1555Den 1536 768 404 798 25 r1555Part2 r1555Part3
private theorem r1555S0N2708 : Budget r1555Packed 1555 r1555Den 0 2708 922 := @join r1555Packed 1555 r1555Den 0 1536 1172 99 823 r1555S0N1536 r1555S1536N1172
theorem r1555 : (∑ j : Row, |coeff 1555 j|) ≤ 8/10^11 :=
  close_row 1555 (p:=r1555Packed) (d:=r1555Den) (b:=922) r1555Bits r1555Scale (by decide) r1555S0N2708
#print axioms r1555
end HopfSpec.MixedReport.FrozenRows.RowBatch
