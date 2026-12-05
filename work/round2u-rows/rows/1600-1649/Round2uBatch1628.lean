import Round2uBatch1628P0
import Round2uBatch1628P1
import Round2uBatch1628P2
import Round2uBatch1628P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1628S0N1536 : Budget r1628Packed 1628 r1628Den 0 1536 96 := @join r1628Packed 1628 r1628Den 0 768 768 48 48 r1628Part0 r1628Part1
private theorem r1628S1536N1172 : Budget r1628Packed 1628 r1628Den 1536 1172 537 := @join r1628Packed 1628 r1628Den 1536 768 404 512 25 r1628Part2 r1628Part3
private theorem r1628S0N2708 : Budget r1628Packed 1628 r1628Den 0 2708 633 := @join r1628Packed 1628 r1628Den 0 1536 1172 96 537 r1628S0N1536 r1628S1536N1172
theorem r1628 : (∑ j : Row, |coeff 1628 j|) ≤ 8/10^11 :=
  close_row 1628 (p:=r1628Packed) (d:=r1628Den) (b:=633) r1628Bits r1628Scale (by decide) r1628S0N2708
#print axioms r1628
end HopfSpec.MixedReport.FrozenRows.RowBatch
