import Round2uBatch1525P0
import Round2uBatch1525P1
import Round2uBatch1525P2
import Round2uBatch1525P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1525S0N1536 : Budget r1525Packed 1525 r1525Den 0 1536 136 := @join r1525Packed 1525 r1525Den 0 768 768 48 88 r1525Part0 r1525Part1
private theorem r1525S1536N1172 : Budget r1525Packed 1525 r1525Den 1536 1172 1434 := @join r1525Packed 1525 r1525Den 1536 768 404 1409 25 r1525Part2 r1525Part3
private theorem r1525S0N2708 : Budget r1525Packed 1525 r1525Den 0 2708 1570 := @join r1525Packed 1525 r1525Den 0 1536 1172 136 1434 r1525S0N1536 r1525S1536N1172
theorem r1525 : (∑ j : Row, |coeff 1525 j|) ≤ 8/10^11 :=
  close_row 1525 (p:=r1525Packed) (d:=r1525Den) (b:=1570) r1525Bits r1525Scale (by decide) r1525S0N2708
#print axioms r1525
end HopfSpec.MixedReport.FrozenRows.RowBatch
