import Round2uBatch1880P0
import Round2uBatch1880P1
import Round2uBatch1880P2
import Round2uBatch1880P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1880S0N1536 : Budget r1880Packed 1880 r1880Den 0 1536 96 := @join r1880Packed 1880 r1880Den 0 768 768 48 48 r1880Part0 r1880Part1
private theorem r1880S1536N1172 : Budget r1880Packed 1880 r1880Den 1536 1172 333 := @join r1880Packed 1880 r1880Den 1536 768 404 308 25 r1880Part2 r1880Part3
private theorem r1880S0N2708 : Budget r1880Packed 1880 r1880Den 0 2708 429 := @join r1880Packed 1880 r1880Den 0 1536 1172 96 333 r1880S0N1536 r1880S1536N1172
theorem r1880 : (∑ j : Row, |coeff 1880 j|) ≤ 8/10^11 :=
  close_row 1880 (p:=r1880Packed) (d:=r1880Den) (b:=429) r1880Bits r1880Scale (by decide) r1880S0N2708
#print axioms r1880
end HopfSpec.MixedReport.FrozenRows.RowBatch
