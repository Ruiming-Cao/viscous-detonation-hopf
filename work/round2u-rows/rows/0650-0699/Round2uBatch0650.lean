import Round2uBatch0650P0
import Round2uBatch0650P1
import Round2uBatch0650P2
import Round2uBatch0650P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0650S0N1536 : Budget r0650Packed 650 r0650Den 0 1536 2711 := @join r0650Packed 650 r0650Den 0 768 768 416 2295 r0650Part0 r0650Part1
private theorem r0650S1536N1172 : Budget r0650Packed 650 r0650Den 1536 1172 2361 := @join r0650Packed 650 r0650Den 1536 768 404 2336 25 r0650Part2 r0650Part3
private theorem r0650S0N2708 : Budget r0650Packed 650 r0650Den 0 2708 5072 := @join r0650Packed 650 r0650Den 0 1536 1172 2711 2361 r0650S0N1536 r0650S1536N1172
theorem r0650 : (∑ j : Row, |coeff 650 j|) ≤ 8/10^11 :=
  close_row 650 (p:=r0650Packed) (d:=r0650Den) (b:=5072) r0650Bits r0650Scale (by decide) r0650S0N2708
#print axioms r0650
end HopfSpec.MixedReport.FrozenRows.RowBatch
