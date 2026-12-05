import Round2uBatch2358P0
import Round2uBatch2358P1
import Round2uBatch2358P2
import Round2uBatch2358P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2358S0N1536 : Budget r2358Packed 2358 r2358Den 0 1536 96 := @join r2358Packed 2358 r2358Den 0 768 768 48 48 r2358Part0 r2358Part1
private theorem r2358S1536N1172 : Budget r2358Packed 2358 r2358Den 1536 1172 743 := @join r2358Packed 2358 r2358Den 1536 768 404 48 695 r2358Part2 r2358Part3
private theorem r2358S0N2708 : Budget r2358Packed 2358 r2358Den 0 2708 839 := @join r2358Packed 2358 r2358Den 0 1536 1172 96 743 r2358S0N1536 r2358S1536N1172
theorem r2358 : (∑ j : Row, |coeff 2358 j|) ≤ 8/10^11 :=
  close_row 2358 (p:=r2358Packed) (d:=r2358Den) (b:=839) r2358Bits r2358Scale (by decide) r2358S0N2708
#print axioms r2358
end HopfSpec.MixedReport.FrozenRows.RowBatch
