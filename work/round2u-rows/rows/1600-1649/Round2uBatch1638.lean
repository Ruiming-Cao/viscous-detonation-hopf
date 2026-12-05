import Round2uBatch1638P0
import Round2uBatch1638P1
import Round2uBatch1638P2
import Round2uBatch1638P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1638S0N1536 : Budget r1638Packed 1638 r1638Den 0 1536 96 := @join r1638Packed 1638 r1638Den 0 768 768 48 48 r1638Part0 r1638Part1
private theorem r1638S1536N1172 : Budget r1638Packed 1638 r1638Den 1536 1172 1972 := @join r1638Packed 1638 r1638Den 1536 768 404 1947 25 r1638Part2 r1638Part3
private theorem r1638S0N2708 : Budget r1638Packed 1638 r1638Den 0 2708 2068 := @join r1638Packed 1638 r1638Den 0 1536 1172 96 1972 r1638S0N1536 r1638S1536N1172
theorem r1638 : (∑ j : Row, |coeff 1638 j|) ≤ 8/10^11 :=
  close_row 1638 (p:=r1638Packed) (d:=r1638Den) (b:=2068) r1638Bits r1638Scale (by decide) r1638S0N2708
#print axioms r1638
end HopfSpec.MixedReport.FrozenRows.RowBatch
