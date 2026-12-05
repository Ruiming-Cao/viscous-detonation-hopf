import Round2uBatch1332P0
import Round2uBatch1332P1
import Round2uBatch1332P2
import Round2uBatch1332P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1332S0N1536 : Budget r1332Packed 1332 r1332Den 0 1536 273 := @join r1332Packed 1332 r1332Den 0 768 768 48 225 r1332Part0 r1332Part1
private theorem r1332S1536N1172 : Budget r1332Packed 1332 r1332Den 1536 1172 621 := @join r1332Packed 1332 r1332Den 1536 768 404 596 25 r1332Part2 r1332Part3
private theorem r1332S0N2708 : Budget r1332Packed 1332 r1332Den 0 2708 894 := @join r1332Packed 1332 r1332Den 0 1536 1172 273 621 r1332S0N1536 r1332S1536N1172
theorem r1332 : (∑ j : Row, |coeff 1332 j|) ≤ 8/10^11 :=
  close_row 1332 (p:=r1332Packed) (d:=r1332Den) (b:=894) r1332Bits r1332Scale (by decide) r1332S0N2708
#print axioms r1332
end HopfSpec.MixedReport.FrozenRows.RowBatch
