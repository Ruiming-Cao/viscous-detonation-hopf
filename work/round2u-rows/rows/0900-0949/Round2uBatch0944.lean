import Round2uBatch0944P0
import Round2uBatch0944P1
import Round2uBatch0944P2
import Round2uBatch0944P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0944S0N1536 : Budget r0944Packed 944 r0944Den 0 1536 553 := @join r0944Packed 944 r0944Den 0 768 768 48 505 r0944Part0 r0944Part1
private theorem r0944S1536N1172 : Budget r0944Packed 944 r0944Den 1536 1172 665 := @join r0944Packed 944 r0944Den 1536 768 404 640 25 r0944Part2 r0944Part3
private theorem r0944S0N2708 : Budget r0944Packed 944 r0944Den 0 2708 1218 := @join r0944Packed 944 r0944Den 0 1536 1172 553 665 r0944S0N1536 r0944S1536N1172
theorem r0944 : (∑ j : Row, |coeff 944 j|) ≤ 8/10^11 :=
  close_row 944 (p:=r0944Packed) (d:=r0944Den) (b:=1218) r0944Bits r0944Scale (by decide) r0944S0N2708
#print axioms r0944
end HopfSpec.MixedReport.FrozenRows.RowBatch
