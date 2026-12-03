import Round2uBatch0248P0
import Round2uBatch0248P1
import Round2uBatch0248P2
import Round2uBatch0248P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0248S0N1536 : Budget r0248Packed 248 r0248Den 0 1536 991 := @join r0248Packed 248 r0248Den 0 768 768 389 602 r0248Part0 r0248Part1
private theorem r0248S1536N1172 : Budget r0248Packed 248 r0248Den 1536 1172 622 := @join r0248Packed 248 r0248Den 1536 768 404 597 25 r0248Part2 r0248Part3
private theorem r0248S0N2708 : Budget r0248Packed 248 r0248Den 0 2708 1613 := @join r0248Packed 248 r0248Den 0 1536 1172 991 622 r0248S0N1536 r0248S1536N1172
theorem r0248 : (∑ j : Row, |coeff 248 j|) ≤ 8/10^11 :=
  close_row 248 (p:=r0248Packed) (d:=r0248Den) (b:=1613) r0248Bits r0248Scale (by decide) r0248S0N2708
#print axioms r0248
end HopfSpec.MixedReport.FrozenRows.RowBatch
