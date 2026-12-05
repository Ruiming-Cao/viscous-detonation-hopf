import Round2uBatch1295P0
import Round2uBatch1295P1
import Round2uBatch1295P2
import Round2uBatch1295P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1295S0N1536 : Budget r1295Packed 1295 r1295Den 0 1536 435 := @join r1295Packed 1295 r1295Den 0 768 768 48 387 r1295Part0 r1295Part1
private theorem r1295S1536N1172 : Budget r1295Packed 1295 r1295Den 1536 1172 789 := @join r1295Packed 1295 r1295Den 1536 768 404 764 25 r1295Part2 r1295Part3
private theorem r1295S0N2708 : Budget r1295Packed 1295 r1295Den 0 2708 1224 := @join r1295Packed 1295 r1295Den 0 1536 1172 435 789 r1295S0N1536 r1295S1536N1172
theorem r1295 : (∑ j : Row, |coeff 1295 j|) ≤ 8/10^11 :=
  close_row 1295 (p:=r1295Packed) (d:=r1295Den) (b:=1224) r1295Bits r1295Scale (by decide) r1295S0N2708
#print axioms r1295
end HopfSpec.MixedReport.FrozenRows.RowBatch
