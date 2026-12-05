import Round2uBatch1353P0
import Round2uBatch1353P1
import Round2uBatch1353P2
import Round2uBatch1353P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1353S0N1536 : Budget r1353Packed 1353 r1353Den 0 1536 410 := @join r1353Packed 1353 r1353Den 0 768 768 48 362 r1353Part0 r1353Part1
private theorem r1353S1536N1172 : Budget r1353Packed 1353 r1353Den 1536 1172 1314 := @join r1353Packed 1353 r1353Den 1536 768 404 1289 25 r1353Part2 r1353Part3
private theorem r1353S0N2708 : Budget r1353Packed 1353 r1353Den 0 2708 1724 := @join r1353Packed 1353 r1353Den 0 1536 1172 410 1314 r1353S0N1536 r1353S1536N1172
theorem r1353 : (∑ j : Row, |coeff 1353 j|) ≤ 8/10^11 :=
  close_row 1353 (p:=r1353Packed) (d:=r1353Den) (b:=1724) r1353Bits r1353Scale (by decide) r1353S0N2708
#print axioms r1353
end HopfSpec.MixedReport.FrozenRows.RowBatch
