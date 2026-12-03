import Round2uBatch0116P0
import Round2uBatch0116P1
import Round2uBatch0116P2
import Round2uBatch0116P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0116S0N1536 : Budget r0116Packed 116 r0116Den 0 1536 1080 := @join r0116Packed 116 r0116Den 0 768 768 473 607 r0116Part0 r0116Part1
private theorem r0116S1536N1172 : Budget r0116Packed 116 r0116Den 1536 1172 574 := @join r0116Packed 116 r0116Den 1536 768 404 549 25 r0116Part2 r0116Part3
private theorem r0116S0N2708 : Budget r0116Packed 116 r0116Den 0 2708 1654 := @join r0116Packed 116 r0116Den 0 1536 1172 1080 574 r0116S0N1536 r0116S1536N1172
theorem r0116 : (∑ j : Row, |coeff 116 j|) ≤ 8/10^11 :=
  close_row 116 (p:=r0116Packed) (d:=r0116Den) (b:=1654) r0116Bits r0116Scale (by decide) r0116S0N2708
#print axioms r0116
end HopfSpec.MixedReport.FrozenRows.RowBatch
