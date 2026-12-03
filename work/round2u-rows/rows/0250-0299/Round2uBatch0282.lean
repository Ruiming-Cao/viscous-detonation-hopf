import Round2uBatch0282P0
import Round2uBatch0282P1
import Round2uBatch0282P2
import Round2uBatch0282P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0282S0N1536 : Budget r0282Packed 282 r0282Den 0 1536 3697 := @join r0282Packed 282 r0282Den 0 768 768 1493 2204 r0282Part0 r0282Part1
private theorem r0282S1536N1172 : Budget r0282Packed 282 r0282Den 1536 1172 2278 := @join r0282Packed 282 r0282Den 1536 768 404 2253 25 r0282Part2 r0282Part3
private theorem r0282S0N2708 : Budget r0282Packed 282 r0282Den 0 2708 5975 := @join r0282Packed 282 r0282Den 0 1536 1172 3697 2278 r0282S0N1536 r0282S1536N1172
theorem r0282 : (∑ j : Row, |coeff 282 j|) ≤ 8/10^11 :=
  close_row 282 (p:=r0282Packed) (d:=r0282Den) (b:=5975) r0282Bits r0282Scale (by decide) r0282S0N2708
#print axioms r0282
end HopfSpec.MixedReport.FrozenRows.RowBatch
