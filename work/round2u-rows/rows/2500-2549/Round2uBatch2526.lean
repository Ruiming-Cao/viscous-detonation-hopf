import Round2uBatch2526P0
import Round2uBatch2526P1
import Round2uBatch2526P2
import Round2uBatch2526P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2526S0N1536 : Budget r2526Packed 2526 r2526Den 0 1536 96 := @join r2526Packed 2526 r2526Den 0 768 768 48 48 r2526Part0 r2526Part1
private theorem r2526S1536N1172 : Budget r2526Packed 2526 r2526Den 1536 1172 6104 := @join r2526Packed 2526 r2526Den 1536 768 404 48 6056 r2526Part2 r2526Part3
private theorem r2526S0N2708 : Budget r2526Packed 2526 r2526Den 0 2708 6200 := @join r2526Packed 2526 r2526Den 0 1536 1172 96 6104 r2526S0N1536 r2526S1536N1172
theorem r2526 : (∑ j : Row, |coeff 2526 j|) ≤ 8/10^11 :=
  close_row 2526 (p:=r2526Packed) (d:=r2526Den) (b:=6200) r2526Bits r2526Scale (by decide) r2526S0N2708
#print axioms r2526
end HopfSpec.MixedReport.FrozenRows.RowBatch
