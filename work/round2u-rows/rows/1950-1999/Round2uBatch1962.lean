import Round2uBatch1962P0
import Round2uBatch1962P1
import Round2uBatch1962P2
import Round2uBatch1962P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1962S0N1536 : Budget r1962Packed 1962 r1962Den 0 1536 96 := @join r1962Packed 1962 r1962Den 0 768 768 48 48 r1962Part0 r1962Part1
private theorem r1962S1536N1172 : Budget r1962Packed 1962 r1962Den 1536 1172 868 := @join r1962Packed 1962 r1962Den 1536 768 404 843 25 r1962Part2 r1962Part3
private theorem r1962S0N2708 : Budget r1962Packed 1962 r1962Den 0 2708 964 := @join r1962Packed 1962 r1962Den 0 1536 1172 96 868 r1962S0N1536 r1962S1536N1172
theorem r1962 : (∑ j : Row, |coeff 1962 j|) ≤ 8/10^11 :=
  close_row 1962 (p:=r1962Packed) (d:=r1962Den) (b:=964) r1962Bits r1962Scale (by decide) r1962S0N2708
#print axioms r1962
end HopfSpec.MixedReport.FrozenRows.RowBatch
