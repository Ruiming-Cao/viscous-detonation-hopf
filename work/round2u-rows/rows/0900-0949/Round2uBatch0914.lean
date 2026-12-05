import Round2uBatch0914P0
import Round2uBatch0914P1
import Round2uBatch0914P2
import Round2uBatch0914P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0914S0N1536 : Budget r0914Packed 914 r0914Den 0 1536 2021 := @join r0914Packed 914 r0914Den 0 768 768 48 1973 r0914Part0 r0914Part1
private theorem r0914S1536N1172 : Budget r0914Packed 914 r0914Den 1536 1172 2183 := @join r0914Packed 914 r0914Den 1536 768 404 2158 25 r0914Part2 r0914Part3
private theorem r0914S0N2708 : Budget r0914Packed 914 r0914Den 0 2708 4204 := @join r0914Packed 914 r0914Den 0 1536 1172 2021 2183 r0914S0N1536 r0914S1536N1172
theorem r0914 : (∑ j : Row, |coeff 914 j|) ≤ 8/10^11 :=
  close_row 914 (p:=r0914Packed) (d:=r0914Den) (b:=4204) r0914Bits r0914Scale (by decide) r0914S0N2708
#print axioms r0914
end HopfSpec.MixedReport.FrozenRows.RowBatch
