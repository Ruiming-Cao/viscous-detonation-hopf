import Round2uBatch0541P0
import Round2uBatch0541P1
import Round2uBatch0541P2
import Round2uBatch0541P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0541S0N1536 : Budget r0541Packed 541 r0541Den 0 1536 1769 := @join r0541Packed 541 r0541Den 0 768 768 434 1335 r0541Part0 r0541Part1
private theorem r0541S1536N1172 : Budget r0541Packed 541 r0541Den 1536 1172 1385 := @join r0541Packed 541 r0541Den 1536 768 404 1360 25 r0541Part2 r0541Part3
private theorem r0541S0N2708 : Budget r0541Packed 541 r0541Den 0 2708 3154 := @join r0541Packed 541 r0541Den 0 1536 1172 1769 1385 r0541S0N1536 r0541S1536N1172
theorem r0541 : (∑ j : Row, |coeff 541 j|) ≤ 8/10^11 :=
  close_row 541 (p:=r0541Packed) (d:=r0541Den) (b:=3154) r0541Bits r0541Scale (by decide) r0541S0N2708
#print axioms r0541
end HopfSpec.MixedReport.FrozenRows.RowBatch
