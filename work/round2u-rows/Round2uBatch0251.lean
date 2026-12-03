import Round2uBatch0251P0
import Round2uBatch0251P1
import Round2uBatch0251P2
import Round2uBatch0251P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0251S0N1536 : Budget r0251Packed 251 r0251Den 0 1536 1310 := @join r0251Packed 251 r0251Den 0 768 768 551 759 r0251Part0 r0251Part1
private theorem r0251S1536N1172 : Budget r0251Packed 251 r0251Den 1536 1172 865 := @join r0251Packed 251 r0251Den 1536 768 404 840 25 r0251Part2 r0251Part3
private theorem r0251S0N2708 : Budget r0251Packed 251 r0251Den 0 2708 2175 := @join r0251Packed 251 r0251Den 0 1536 1172 1310 865 r0251S0N1536 r0251S1536N1172
theorem r0251 : (∑ j : Row, |coeff 251 j|) ≤ 8/10^11 :=
  close_row 251 (p:=r0251Packed) (d:=r0251Den) (b:=2175) r0251Bits r0251Scale (by decide) r0251S0N2708
#print axioms r0251
end HopfSpec.MixedReport.FrozenRows.RowBatch
