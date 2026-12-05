import Round2uBatch2609P0
import Round2uBatch2609P1
import Round2uBatch2609P2
import Round2uBatch2609P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2609S0N1536 : Budget r2609Packed 2609 r2609Den 0 1536 96 := @join r2609Packed 2609 r2609Den 0 768 768 48 48 r2609Part0 r2609Part1
private theorem r2609S1536N1172 : Budget r2609Packed 2609 r2609Den 1536 1172 1947 := @join r2609Packed 2609 r2609Den 1536 768 404 48 1899 r2609Part2 r2609Part3
private theorem r2609S0N2708 : Budget r2609Packed 2609 r2609Den 0 2708 2043 := @join r2609Packed 2609 r2609Den 0 1536 1172 96 1947 r2609S0N1536 r2609S1536N1172
theorem r2609 : (∑ j : Row, |coeff 2609 j|) ≤ 8/10^11 :=
  close_row 2609 (p:=r2609Packed) (d:=r2609Den) (b:=2043) r2609Bits r2609Scale (by decide) r2609S0N2708
#print axioms r2609
end HopfSpec.MixedReport.FrozenRows.RowBatch
