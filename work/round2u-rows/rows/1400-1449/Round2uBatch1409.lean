import Round2uBatch1409P0
import Round2uBatch1409P1
import Round2uBatch1409P2
import Round2uBatch1409P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1409S0N1536 : Budget r1409Packed 1409 r1409Den 0 1536 339 := @join r1409Packed 1409 r1409Den 0 768 768 48 291 r1409Part0 r1409Part1
private theorem r1409S1536N1172 : Budget r1409Packed 1409 r1409Den 1536 1172 1335 := @join r1409Packed 1409 r1409Den 1536 768 404 1310 25 r1409Part2 r1409Part3
private theorem r1409S0N2708 : Budget r1409Packed 1409 r1409Den 0 2708 1674 := @join r1409Packed 1409 r1409Den 0 1536 1172 339 1335 r1409S0N1536 r1409S1536N1172
theorem r1409 : (∑ j : Row, |coeff 1409 j|) ≤ 8/10^11 :=
  close_row 1409 (p:=r1409Packed) (d:=r1409Den) (b:=1674) r1409Bits r1409Scale (by decide) r1409S0N2708
#print axioms r1409
end HopfSpec.MixedReport.FrozenRows.RowBatch
