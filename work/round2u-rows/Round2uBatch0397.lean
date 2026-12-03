import Round2uBatch0397P0
import Round2uBatch0397P1
import Round2uBatch0397P2
import Round2uBatch0397P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0397S0N1536 : Budget r0397Packed 397 r0397Den 0 1536 1947 := @join r0397Packed 397 r0397Den 0 768 768 662 1285 r0397Part0 r0397Part1
private theorem r0397S1536N1172 : Budget r0397Packed 397 r0397Den 1536 1172 1439 := @join r0397Packed 397 r0397Den 1536 768 404 1414 25 r0397Part2 r0397Part3
private theorem r0397S0N2708 : Budget r0397Packed 397 r0397Den 0 2708 3386 := @join r0397Packed 397 r0397Den 0 1536 1172 1947 1439 r0397S0N1536 r0397S1536N1172
theorem r0397 : (∑ j : Row, |coeff 397 j|) ≤ 8/10^11 :=
  close_row 397 (p:=r0397Packed) (d:=r0397Den) (b:=3386) r0397Bits r0397Scale (by decide) r0397S0N2708
#print axioms r0397
end HopfSpec.MixedReport.FrozenRows.RowBatch
