import Round2uBatch1222P0
import Round2uBatch1222P1
import Round2uBatch1222P2
import Round2uBatch1222P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1222S0N1536 : Budget r1222Packed 1222 r1222Den 0 1536 1044 := @join r1222Packed 1222 r1222Den 0 768 768 48 996 r1222Part0 r1222Part1
private theorem r1222S1536N1172 : Budget r1222Packed 1222 r1222Den 1536 1172 2299 := @join r1222Packed 1222 r1222Den 1536 768 404 2273 26 r1222Part2 r1222Part3
private theorem r1222S0N2708 : Budget r1222Packed 1222 r1222Den 0 2708 3343 := @join r1222Packed 1222 r1222Den 0 1536 1172 1044 2299 r1222S0N1536 r1222S1536N1172
theorem r1222 : (∑ j : Row, |coeff 1222 j|) ≤ 8/10^11 :=
  close_row 1222 (p:=r1222Packed) (d:=r1222Den) (b:=3343) r1222Bits r1222Scale (by decide) r1222S0N2708
#print axioms r1222
end HopfSpec.MixedReport.FrozenRows.RowBatch
