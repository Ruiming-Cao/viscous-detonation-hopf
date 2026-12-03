import Round2uBatch0123P0
import Round2uBatch0123P1
import Round2uBatch0123P2
import Round2uBatch0123P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0123S0N1536 : Budget r0123Packed 123 r0123Den 0 1536 1416 := @join r0123Packed 123 r0123Den 0 768 768 665 751 r0123Part0 r0123Part1
private theorem r0123S1536N1172 : Budget r0123Packed 123 r0123Den 1536 1172 738 := @join r0123Packed 123 r0123Den 1536 768 404 713 25 r0123Part2 r0123Part3
private theorem r0123S0N2708 : Budget r0123Packed 123 r0123Den 0 2708 2154 := @join r0123Packed 123 r0123Den 0 1536 1172 1416 738 r0123S0N1536 r0123S1536N1172
theorem r0123 : (∑ j : Row, |coeff 123 j|) ≤ 8/10^11 :=
  close_row 123 (p:=r0123Packed) (d:=r0123Den) (b:=2154) r0123Bits r0123Scale (by decide) r0123S0N2708
#print axioms r0123
end HopfSpec.MixedReport.FrozenRows.RowBatch
