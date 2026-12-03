import Round2uBatch0388P0
import Round2uBatch0388P1
import Round2uBatch0388P2
import Round2uBatch0388P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0388S0N1536 : Budget r0388Packed 388 r0388Den 0 1536 864 := @join r0388Packed 388 r0388Den 0 768 768 298 566 r0388Part0 r0388Part1
private theorem r0388S1536N1172 : Budget r0388Packed 388 r0388Den 1536 1172 582 := @join r0388Packed 388 r0388Den 1536 768 404 557 25 r0388Part2 r0388Part3
private theorem r0388S0N2708 : Budget r0388Packed 388 r0388Den 0 2708 1446 := @join r0388Packed 388 r0388Den 0 1536 1172 864 582 r0388S0N1536 r0388S1536N1172
theorem r0388 : (∑ j : Row, |coeff 388 j|) ≤ 8/10^11 :=
  close_row 388 (p:=r0388Packed) (d:=r0388Den) (b:=1446) r0388Bits r0388Scale (by decide) r0388S0N2708
#print axioms r0388
end HopfSpec.MixedReport.FrozenRows.RowBatch
