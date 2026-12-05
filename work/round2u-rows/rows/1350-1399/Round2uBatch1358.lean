import Round2uBatch1358P0
import Round2uBatch1358P1
import Round2uBatch1358P2
import Round2uBatch1358P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1358S0N1536 : Budget r1358Packed 1358 r1358Den 0 1536 764 := @join r1358Packed 1358 r1358Den 0 768 768 48 716 r1358Part0 r1358Part1
private theorem r1358S1536N1172 : Budget r1358Packed 1358 r1358Den 1536 1172 2420 := @join r1358Packed 1358 r1358Den 1536 768 404 2395 25 r1358Part2 r1358Part3
private theorem r1358S0N2708 : Budget r1358Packed 1358 r1358Den 0 2708 3184 := @join r1358Packed 1358 r1358Den 0 1536 1172 764 2420 r1358S0N1536 r1358S1536N1172
theorem r1358 : (∑ j : Row, |coeff 1358 j|) ≤ 8/10^11 :=
  close_row 1358 (p:=r1358Packed) (d:=r1358Den) (b:=3184) r1358Bits r1358Scale (by decide) r1358S0N2708
#print axioms r1358
end HopfSpec.MixedReport.FrozenRows.RowBatch
