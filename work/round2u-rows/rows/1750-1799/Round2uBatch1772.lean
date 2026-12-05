import Round2uBatch1772P0
import Round2uBatch1772P1
import Round2uBatch1772P2
import Round2uBatch1772P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1772S0N1536 : Budget r1772Packed 1772 r1772Den 0 1536 96 := @join r1772Packed 1772 r1772Den 0 768 768 48 48 r1772Part0 r1772Part1
private theorem r1772S1536N1172 : Budget r1772Packed 1772 r1772Den 1536 1172 422 := @join r1772Packed 1772 r1772Den 1536 768 404 397 25 r1772Part2 r1772Part3
private theorem r1772S0N2708 : Budget r1772Packed 1772 r1772Den 0 2708 518 := @join r1772Packed 1772 r1772Den 0 1536 1172 96 422 r1772S0N1536 r1772S1536N1172
theorem r1772 : (∑ j : Row, |coeff 1772 j|) ≤ 8/10^11 :=
  close_row 1772 (p:=r1772Packed) (d:=r1772Den) (b:=518) r1772Bits r1772Scale (by decide) r1772S0N2708
#print axioms r1772
end HopfSpec.MixedReport.FrozenRows.RowBatch
