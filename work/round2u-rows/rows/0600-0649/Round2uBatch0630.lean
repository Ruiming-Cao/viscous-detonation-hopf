import Round2uBatch0630P0
import Round2uBatch0630P1
import Round2uBatch0630P2
import Round2uBatch0630P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0630S0N1536 : Budget r0630Packed 630 r0630Den 0 1536 2744 := @join r0630Packed 630 r0630Den 0 768 768 486 2258 r0630Part0 r0630Part1
private theorem r0630S1536N1172 : Budget r0630Packed 630 r0630Den 1536 1172 2268 := @join r0630Packed 630 r0630Den 1536 768 404 2242 26 r0630Part2 r0630Part3
private theorem r0630S0N2708 : Budget r0630Packed 630 r0630Den 0 2708 5012 := @join r0630Packed 630 r0630Den 0 1536 1172 2744 2268 r0630S0N1536 r0630S1536N1172
theorem r0630 : (∑ j : Row, |coeff 630 j|) ≤ 8/10^11 :=
  close_row 630 (p:=r0630Packed) (d:=r0630Den) (b:=5012) r0630Bits r0630Scale (by decide) r0630S0N2708
#print axioms r0630
end HopfSpec.MixedReport.FrozenRows.RowBatch
