import Round2uBatch1904P0
import Round2uBatch1904P1
import Round2uBatch1904P2
import Round2uBatch1904P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1904S0N1536 : Budget r1904Packed 1904 r1904Den 0 1536 96 := @join r1904Packed 1904 r1904Den 0 768 768 48 48 r1904Part0 r1904Part1
private theorem r1904S1536N1172 : Budget r1904Packed 1904 r1904Den 1536 1172 308 := @join r1904Packed 1904 r1904Den 1536 768 404 283 25 r1904Part2 r1904Part3
private theorem r1904S0N2708 : Budget r1904Packed 1904 r1904Den 0 2708 404 := @join r1904Packed 1904 r1904Den 0 1536 1172 96 308 r1904S0N1536 r1904S1536N1172
theorem r1904 : (∑ j : Row, |coeff 1904 j|) ≤ 8/10^11 :=
  close_row 1904 (p:=r1904Packed) (d:=r1904Den) (b:=404) r1904Bits r1904Scale (by decide) r1904S0N2708
#print axioms r1904
end HopfSpec.MixedReport.FrozenRows.RowBatch
