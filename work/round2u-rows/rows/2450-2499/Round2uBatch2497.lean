import Round2uBatch2497P0
import Round2uBatch2497P1
import Round2uBatch2497P2
import Round2uBatch2497P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2497S0N1536 : Budget r2497Packed 2497 r2497Den 0 1536 96 := @join r2497Packed 2497 r2497Den 0 768 768 48 48 r2497Part0 r2497Part1
private theorem r2497S1536N1172 : Budget r2497Packed 2497 r2497Den 1536 1172 4193 := @join r2497Packed 2497 r2497Den 1536 768 404 48 4145 r2497Part2 r2497Part3
private theorem r2497S0N2708 : Budget r2497Packed 2497 r2497Den 0 2708 4289 := @join r2497Packed 2497 r2497Den 0 1536 1172 96 4193 r2497S0N1536 r2497S1536N1172
theorem r2497 : (∑ j : Row, |coeff 2497 j|) ≤ 8/10^11 :=
  close_row 2497 (p:=r2497Packed) (d:=r2497Den) (b:=4289) r2497Bits r2497Scale (by decide) r2497S0N2708
#print axioms r2497
end HopfSpec.MixedReport.FrozenRows.RowBatch
