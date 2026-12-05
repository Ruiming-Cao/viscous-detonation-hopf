import Round2uBatch1914P0
import Round2uBatch1914P1
import Round2uBatch1914P2
import Round2uBatch1914P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1914S0N1536 : Budget r1914Packed 1914 r1914Den 0 1536 96 := @join r1914Packed 1914 r1914Den 0 768 768 48 48 r1914Part0 r1914Part1
private theorem r1914S1536N1172 : Budget r1914Packed 1914 r1914Den 1536 1172 1145 := @join r1914Packed 1914 r1914Den 1536 768 404 1118 27 r1914Part2 r1914Part3
private theorem r1914S0N2708 : Budget r1914Packed 1914 r1914Den 0 2708 1241 := @join r1914Packed 1914 r1914Den 0 1536 1172 96 1145 r1914S0N1536 r1914S1536N1172
theorem r1914 : (∑ j : Row, |coeff 1914 j|) ≤ 8/10^11 :=
  close_row 1914 (p:=r1914Packed) (d:=r1914Den) (b:=1241) r1914Bits r1914Scale (by decide) r1914S0N2708
#print axioms r1914
end HopfSpec.MixedReport.FrozenRows.RowBatch
