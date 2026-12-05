import Round2uBatch1251P0
import Round2uBatch1251P1
import Round2uBatch1251P2
import Round2uBatch1251P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1251S0N1536 : Budget r1251Packed 1251 r1251Den 0 1536 427 := @join r1251Packed 1251 r1251Den 0 768 768 48 379 r1251Part0 r1251Part1
private theorem r1251S1536N1172 : Budget r1251Packed 1251 r1251Den 1536 1172 820 := @join r1251Packed 1251 r1251Den 1536 768 404 795 25 r1251Part2 r1251Part3
private theorem r1251S0N2708 : Budget r1251Packed 1251 r1251Den 0 2708 1247 := @join r1251Packed 1251 r1251Den 0 1536 1172 427 820 r1251S0N1536 r1251S1536N1172
theorem r1251 : (∑ j : Row, |coeff 1251 j|) ≤ 8/10^11 :=
  close_row 1251 (p:=r1251Packed) (d:=r1251Den) (b:=1247) r1251Bits r1251Scale (by decide) r1251S0N2708
#print axioms r1251
end HopfSpec.MixedReport.FrozenRows.RowBatch
