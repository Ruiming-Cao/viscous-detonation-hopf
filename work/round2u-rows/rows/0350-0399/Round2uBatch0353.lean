import Round2uBatch0353P0
import Round2uBatch0353P1
import Round2uBatch0353P2
import Round2uBatch0353P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0353S0N1536 : Budget r0353Packed 353 r0353Den 0 1536 2061 := @join r0353Packed 353 r0353Den 0 768 768 718 1343 r0353Part0 r0353Part1
private theorem r0353S1536N1172 : Budget r0353Packed 353 r0353Den 1536 1172 1400 := @join r0353Packed 353 r0353Den 1536 768 404 1375 25 r0353Part2 r0353Part3
private theorem r0353S0N2708 : Budget r0353Packed 353 r0353Den 0 2708 3461 := @join r0353Packed 353 r0353Den 0 1536 1172 2061 1400 r0353S0N1536 r0353S1536N1172
theorem r0353 : (∑ j : Row, |coeff 353 j|) ≤ 8/10^11 :=
  close_row 353 (p:=r0353Packed) (d:=r0353Den) (b:=3461) r0353Bits r0353Scale (by decide) r0353S0N2708
#print axioms r0353
end HopfSpec.MixedReport.FrozenRows.RowBatch
