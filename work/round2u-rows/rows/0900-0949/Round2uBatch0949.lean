import Round2uBatch0949P0
import Round2uBatch0949P1
import Round2uBatch0949P2
import Round2uBatch0949P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0949S0N1536 : Budget r0949Packed 949 r0949Den 0 1536 1099 := @join r0949Packed 949 r0949Den 0 768 768 48 1051 r0949Part0 r0949Part1
private theorem r0949S1536N1172 : Budget r0949Packed 949 r0949Den 1536 1172 1435 := @join r0949Packed 949 r0949Den 1536 768 404 1410 25 r0949Part2 r0949Part3
private theorem r0949S0N2708 : Budget r0949Packed 949 r0949Den 0 2708 2534 := @join r0949Packed 949 r0949Den 0 1536 1172 1099 1435 r0949S0N1536 r0949S1536N1172
theorem r0949 : (∑ j : Row, |coeff 949 j|) ≤ 8/10^11 :=
  close_row 949 (p:=r0949Packed) (d:=r0949Den) (b:=2534) r0949Bits r0949Scale (by decide) r0949S0N2708
#print axioms r0949
end HopfSpec.MixedReport.FrozenRows.RowBatch
