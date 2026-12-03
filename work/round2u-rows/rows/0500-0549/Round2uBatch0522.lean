import Round2uBatch0522P0
import Round2uBatch0522P1
import Round2uBatch0522P2
import Round2uBatch0522P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0522S0N1536 : Budget r0522Packed 522 r0522Den 0 1536 3178 := @join r0522Packed 522 r0522Den 0 768 768 779 2399 r0522Part0 r0522Part1
private theorem r0522S1536N1172 : Budget r0522Packed 522 r0522Den 1536 1172 2272 := @join r0522Packed 522 r0522Den 1536 768 404 2247 25 r0522Part2 r0522Part3
private theorem r0522S0N2708 : Budget r0522Packed 522 r0522Den 0 2708 5450 := @join r0522Packed 522 r0522Den 0 1536 1172 3178 2272 r0522S0N1536 r0522S1536N1172
theorem r0522 : (∑ j : Row, |coeff 522 j|) ≤ 8/10^11 :=
  close_row 522 (p:=r0522Packed) (d:=r0522Den) (b:=5450) r0522Bits r0522Scale (by decide) r0522S0N2708
#print axioms r0522
end HopfSpec.MixedReport.FrozenRows.RowBatch
