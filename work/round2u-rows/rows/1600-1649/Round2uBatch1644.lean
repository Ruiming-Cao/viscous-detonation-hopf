import Round2uBatch1644P0
import Round2uBatch1644P1
import Round2uBatch1644P2
import Round2uBatch1644P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1644S0N1536 : Budget r1644Packed 1644 r1644Den 0 1536 96 := @join r1644Packed 1644 r1644Den 0 768 768 48 48 r1644Part0 r1644Part1
private theorem r1644S1536N1172 : Budget r1644Packed 1644 r1644Den 1536 1172 496 := @join r1644Packed 1644 r1644Den 1536 768 404 471 25 r1644Part2 r1644Part3
private theorem r1644S0N2708 : Budget r1644Packed 1644 r1644Den 0 2708 592 := @join r1644Packed 1644 r1644Den 0 1536 1172 96 496 r1644S0N1536 r1644S1536N1172
theorem r1644 : (∑ j : Row, |coeff 1644 j|) ≤ 8/10^11 :=
  close_row 1644 (p:=r1644Packed) (d:=r1644Den) (b:=592) r1644Bits r1644Scale (by decide) r1644S0N2708
#print axioms r1644
end HopfSpec.MixedReport.FrozenRows.RowBatch
