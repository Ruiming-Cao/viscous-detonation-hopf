import Round2uBatch1347P0
import Round2uBatch1347P1
import Round2uBatch1347P2
import Round2uBatch1347P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1347S0N1536 : Budget r1347Packed 1347 r1347Den 0 1536 373 := @join r1347Packed 1347 r1347Den 0 768 768 48 325 r1347Part0 r1347Part1
private theorem r1347S1536N1172 : Budget r1347Packed 1347 r1347Den 1536 1172 860 := @join r1347Packed 1347 r1347Den 1536 768 404 835 25 r1347Part2 r1347Part3
private theorem r1347S0N2708 : Budget r1347Packed 1347 r1347Den 0 2708 1233 := @join r1347Packed 1347 r1347Den 0 1536 1172 373 860 r1347S0N1536 r1347S1536N1172
theorem r1347 : (∑ j : Row, |coeff 1347 j|) ≤ 8/10^11 :=
  close_row 1347 (p:=r1347Packed) (d:=r1347Den) (b:=1233) r1347Bits r1347Scale (by decide) r1347S0N2708
#print axioms r1347
end HopfSpec.MixedReport.FrozenRows.RowBatch
