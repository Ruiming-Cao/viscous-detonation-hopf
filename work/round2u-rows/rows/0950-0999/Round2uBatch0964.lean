import Round2uBatch0964P0
import Round2uBatch0964P1
import Round2uBatch0964P2
import Round2uBatch0964P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0964S0N1536 : Budget r0964Packed 964 r0964Den 0 1536 492 := @join r0964Packed 964 r0964Den 0 768 768 48 444 r0964Part0 r0964Part1
private theorem r0964S1536N1172 : Budget r0964Packed 964 r0964Den 1536 1172 610 := @join r0964Packed 964 r0964Den 1536 768 404 585 25 r0964Part2 r0964Part3
private theorem r0964S0N2708 : Budget r0964Packed 964 r0964Den 0 2708 1102 := @join r0964Packed 964 r0964Den 0 1536 1172 492 610 r0964S0N1536 r0964S1536N1172
theorem r0964 : (∑ j : Row, |coeff 964 j|) ≤ 8/10^11 :=
  close_row 964 (p:=r0964Packed) (d:=r0964Den) (b:=1102) r0964Bits r0964Scale (by decide) r0964S0N2708
#print axioms r0964
end HopfSpec.MixedReport.FrozenRows.RowBatch
