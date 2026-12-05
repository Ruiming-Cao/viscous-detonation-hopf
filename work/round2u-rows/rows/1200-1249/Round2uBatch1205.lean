import Round2uBatch1205P0
import Round2uBatch1205P1
import Round2uBatch1205P2
import Round2uBatch1205P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1205S0N1536 : Budget r1205Packed 1205 r1205Den 0 1536 768 := @join r1205Packed 1205 r1205Den 0 768 768 48 720 r1205Part0 r1205Part1
private theorem r1205S1536N1172 : Budget r1205Packed 1205 r1205Den 1536 1172 1379 := @join r1205Packed 1205 r1205Den 1536 768 404 1354 25 r1205Part2 r1205Part3
private theorem r1205S0N2708 : Budget r1205Packed 1205 r1205Den 0 2708 2147 := @join r1205Packed 1205 r1205Den 0 1536 1172 768 1379 r1205S0N1536 r1205S1536N1172
theorem r1205 : (∑ j : Row, |coeff 1205 j|) ≤ 8/10^11 :=
  close_row 1205 (p:=r1205Packed) (d:=r1205Den) (b:=2147) r1205Bits r1205Scale (by decide) r1205S0N2708
#print axioms r1205
end HopfSpec.MixedReport.FrozenRows.RowBatch
