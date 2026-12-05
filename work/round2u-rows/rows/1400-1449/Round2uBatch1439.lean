import Round2uBatch1439P0
import Round2uBatch1439P1
import Round2uBatch1439P2
import Round2uBatch1439P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1439S0N1536 : Budget r1439Packed 1439 r1439Den 0 1536 225 := @join r1439Packed 1439 r1439Den 0 768 768 48 177 r1439Part0 r1439Part1
private theorem r1439S1536N1172 : Budget r1439Packed 1439 r1439Den 1536 1172 831 := @join r1439Packed 1439 r1439Den 1536 768 404 806 25 r1439Part2 r1439Part3
private theorem r1439S0N2708 : Budget r1439Packed 1439 r1439Den 0 2708 1056 := @join r1439Packed 1439 r1439Den 0 1536 1172 225 831 r1439S0N1536 r1439S1536N1172
theorem r1439 : (∑ j : Row, |coeff 1439 j|) ≤ 8/10^11 :=
  close_row 1439 (p:=r1439Packed) (d:=r1439Den) (b:=1056) r1439Bits r1439Scale (by decide) r1439S0N2708
#print axioms r1439
end HopfSpec.MixedReport.FrozenRows.RowBatch
