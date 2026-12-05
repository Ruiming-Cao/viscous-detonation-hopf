import Round2uBatch1912P0
import Round2uBatch1912P1
import Round2uBatch1912P2
import Round2uBatch1912P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1912S0N1536 : Budget r1912Packed 1912 r1912Den 0 1536 96 := @join r1912Packed 1912 r1912Den 0 768 768 48 48 r1912Part0 r1912Part1
private theorem r1912S1536N1172 : Budget r1912Packed 1912 r1912Den 1536 1172 290 := @join r1912Packed 1912 r1912Den 1536 768 404 265 25 r1912Part2 r1912Part3
private theorem r1912S0N2708 : Budget r1912Packed 1912 r1912Den 0 2708 386 := @join r1912Packed 1912 r1912Den 0 1536 1172 96 290 r1912S0N1536 r1912S1536N1172
theorem r1912 : (∑ j : Row, |coeff 1912 j|) ≤ 8/10^11 :=
  close_row 1912 (p:=r1912Packed) (d:=r1912Den) (b:=386) r1912Bits r1912Scale (by decide) r1912S0N2708
#print axioms r1912
end HopfSpec.MixedReport.FrozenRows.RowBatch
