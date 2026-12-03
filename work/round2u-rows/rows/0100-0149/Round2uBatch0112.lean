import Round2uBatch0112P0
import Round2uBatch0112P1
import Round2uBatch0112P2
import Round2uBatch0112P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0112S0N1536 : Budget r0112Packed 112 r0112Den 0 1536 1050 := @join r0112Packed 112 r0112Den 0 768 768 474 576 r0112Part0 r0112Part1
private theorem r0112S1536N1172 : Budget r0112Packed 112 r0112Den 1536 1172 610 := @join r0112Packed 112 r0112Den 1536 768 404 585 25 r0112Part2 r0112Part3
private theorem r0112S0N2708 : Budget r0112Packed 112 r0112Den 0 2708 1660 := @join r0112Packed 112 r0112Den 0 1536 1172 1050 610 r0112S0N1536 r0112S1536N1172
theorem r0112 : (∑ j : Row, |coeff 112 j|) ≤ 8/10^11 :=
  close_row 112 (p:=r0112Packed) (d:=r0112Den) (b:=1660) r0112Bits r0112Scale (by decide) r0112S0N2708
#print axioms r0112
end HopfSpec.MixedReport.FrozenRows.RowBatch
