import Round2uBatch0409P0
import Round2uBatch0409P1
import Round2uBatch0409P2
import Round2uBatch0409P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0409S0N1536 : Budget r0409Packed 409 r0409Den 0 1536 2013 := @join r0409Packed 409 r0409Den 0 768 768 639 1374 r0409Part0 r0409Part1
private theorem r0409S1536N1172 : Budget r0409Packed 409 r0409Den 1536 1172 1429 := @join r0409Packed 409 r0409Den 1536 768 404 1404 25 r0409Part2 r0409Part3
private theorem r0409S0N2708 : Budget r0409Packed 409 r0409Den 0 2708 3442 := @join r0409Packed 409 r0409Den 0 1536 1172 2013 1429 r0409S0N1536 r0409S1536N1172
theorem r0409 : (∑ j : Row, |coeff 409 j|) ≤ 8/10^11 :=
  close_row 409 (p:=r0409Packed) (d:=r0409Den) (b:=3442) r0409Bits r0409Scale (by decide) r0409S0N2708
#print axioms r0409
end HopfSpec.MixedReport.FrozenRows.RowBatch
