import Round2uBatch1397P0
import Round2uBatch1397P1
import Round2uBatch1397P2
import Round2uBatch1397P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1397S0N1536 : Budget r1397Packed 1397 r1397Den 0 1536 361 := @join r1397Packed 1397 r1397Den 0 768 768 48 313 r1397Part0 r1397Part1
private theorem r1397S1536N1172 : Budget r1397Packed 1397 r1397Den 1536 1172 1417 := @join r1397Packed 1397 r1397Den 1536 768 404 1392 25 r1397Part2 r1397Part3
private theorem r1397S0N2708 : Budget r1397Packed 1397 r1397Den 0 2708 1778 := @join r1397Packed 1397 r1397Den 0 1536 1172 361 1417 r1397S0N1536 r1397S1536N1172
theorem r1397 : (∑ j : Row, |coeff 1397 j|) ≤ 8/10^11 :=
  close_row 1397 (p:=r1397Packed) (d:=r1397Den) (b:=1778) r1397Bits r1397Scale (by decide) r1397S0N2708
#print axioms r1397
end HopfSpec.MixedReport.FrozenRows.RowBatch
