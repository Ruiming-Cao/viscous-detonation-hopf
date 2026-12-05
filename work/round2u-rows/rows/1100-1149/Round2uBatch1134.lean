import Round2uBatch1134P0
import Round2uBatch1134P1
import Round2uBatch1134P2
import Round2uBatch1134P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1134S0N1536 : Budget r1134Packed 1134 r1134Den 0 1536 1385 := @join r1134Packed 1134 r1134Den 0 768 768 48 1337 r1134Part0 r1134Part1
private theorem r1134S1536N1172 : Budget r1134Packed 1134 r1134Den 1536 1172 2388 := @join r1134Packed 1134 r1134Den 1536 768 404 2362 26 r1134Part2 r1134Part3
private theorem r1134S0N2708 : Budget r1134Packed 1134 r1134Den 0 2708 3773 := @join r1134Packed 1134 r1134Den 0 1536 1172 1385 2388 r1134S0N1536 r1134S1536N1172
theorem r1134 : (∑ j : Row, |coeff 1134 j|) ≤ 8/10^11 :=
  close_row 1134 (p:=r1134Packed) (d:=r1134Den) (b:=3773) r1134Bits r1134Scale (by decide) r1134S0N2708
#print axioms r1134
end HopfSpec.MixedReport.FrozenRows.RowBatch
