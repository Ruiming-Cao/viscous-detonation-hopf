import Round2uBatch1938P0
import Round2uBatch1938P1
import Round2uBatch1938P2
import Round2uBatch1938P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1938S0N1536 : Budget r1938Packed 1938 r1938Den 0 1536 96 := @join r1938Packed 1938 r1938Den 0 768 768 48 48 r1938Part0 r1938Part1
private theorem r1938S1536N1172 : Budget r1938Packed 1938 r1938Den 1536 1172 928 := @join r1938Packed 1938 r1938Den 1536 768 404 903 25 r1938Part2 r1938Part3
private theorem r1938S0N2708 : Budget r1938Packed 1938 r1938Den 0 2708 1024 := @join r1938Packed 1938 r1938Den 0 1536 1172 96 928 r1938S0N1536 r1938S1536N1172
theorem r1938 : (∑ j : Row, |coeff 1938 j|) ≤ 8/10^11 :=
  close_row 1938 (p:=r1938Packed) (d:=r1938Den) (b:=1024) r1938Bits r1938Scale (by decide) r1938S0N2708
#print axioms r1938
end HopfSpec.MixedReport.FrozenRows.RowBatch
