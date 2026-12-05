import Round2uBatch1666P0
import Round2uBatch1666P1
import Round2uBatch1666P2
import Round2uBatch1666P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1666S0N1536 : Budget r1666Packed 1666 r1666Den 0 1536 96 := @join r1666Packed 1666 r1666Den 0 768 768 48 48 r1666Part0 r1666Part1
private theorem r1666S1536N1172 : Budget r1666Packed 1666 r1666Den 1536 1172 1973 := @join r1666Packed 1666 r1666Den 1536 768 404 1947 26 r1666Part2 r1666Part3
private theorem r1666S0N2708 : Budget r1666Packed 1666 r1666Den 0 2708 2069 := @join r1666Packed 1666 r1666Den 0 1536 1172 96 1973 r1666S0N1536 r1666S1536N1172
theorem r1666 : (∑ j : Row, |coeff 1666 j|) ≤ 8/10^11 :=
  close_row 1666 (p:=r1666Packed) (d:=r1666Den) (b:=2069) r1666Bits r1666Scale (by decide) r1666S0N2708
#print axioms r1666
end HopfSpec.MixedReport.FrozenRows.RowBatch
