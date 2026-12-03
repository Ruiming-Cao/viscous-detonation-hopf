import Round2uBatch0099P0
import Round2uBatch0099P1
import Round2uBatch0099P2
import Round2uBatch0099P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0099S0N1536 : Budget r0099Packed 99 r0099Den 0 1536 1400 := @join r0099Packed 99 r0099Den 0 768 768 683 717 r0099Part0 r0099Part1
private theorem r0099S1536N1172 : Budget r0099Packed 99 r0099Den 1536 1172 805 := @join r0099Packed 99 r0099Den 1536 768 404 780 25 r0099Part2 r0099Part3
private theorem r0099S0N2708 : Budget r0099Packed 99 r0099Den 0 2708 2205 := @join r0099Packed 99 r0099Den 0 1536 1172 1400 805 r0099S0N1536 r0099S1536N1172
theorem r0099 : (∑ j : Row, |coeff 99 j|) ≤ 8/10^11 :=
  close_row 99 (p:=r0099Packed) (d:=r0099Den) (b:=2205) r0099Bits r0099Scale (by decide) r0099S0N2708
#print axioms r0099
end HopfSpec.MixedReport.FrozenRows.RowBatch
