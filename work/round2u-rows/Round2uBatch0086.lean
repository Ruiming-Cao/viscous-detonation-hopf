import Round2uBatch0086P0
import Round2uBatch0086P1
import Round2uBatch0086P2
import Round2uBatch0086P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0086S0N1536 : Budget r0086Packed 86 r0086Den 0 1536 4281 := @join r0086Packed 86 r0086Den 0 768 768 2097 2184 r0086Part0 r0086Part1
private theorem r0086S1536N1172 : Budget r0086Packed 86 r0086Den 1536 1172 2308 := @join r0086Packed 86 r0086Den 1536 768 404 2282 26 r0086Part2 r0086Part3
private theorem r0086S0N2708 : Budget r0086Packed 86 r0086Den 0 2708 6589 := @join r0086Packed 86 r0086Den 0 1536 1172 4281 2308 r0086S0N1536 r0086S1536N1172
theorem r0086 : (∑ j : Row, |coeff 86 j|) ≤ 8/10^11 :=
  close_row 86 (p:=r0086Packed) (d:=r0086Den) (b:=6589) r0086Bits r0086Scale (by decide) r0086S0N2708
#print axioms r0086
end HopfSpec.MixedReport.FrozenRows.RowBatch
