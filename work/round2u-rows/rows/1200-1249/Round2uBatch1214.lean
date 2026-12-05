import Round2uBatch1214P0
import Round2uBatch1214P1
import Round2uBatch1214P2
import Round2uBatch1214P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1214S0N1536 : Budget r1214Packed 1214 r1214Den 0 1536 1062 := @join r1214Packed 1214 r1214Den 0 768 768 48 1014 r1214Part0 r1214Part1
private theorem r1214S1536N1172 : Budget r1214Packed 1214 r1214Den 1536 1172 2631 := @join r1214Packed 1214 r1214Den 1536 768 404 2606 25 r1214Part2 r1214Part3
private theorem r1214S0N2708 : Budget r1214Packed 1214 r1214Den 0 2708 3693 := @join r1214Packed 1214 r1214Den 0 1536 1172 1062 2631 r1214S0N1536 r1214S1536N1172
theorem r1214 : (∑ j : Row, |coeff 1214 j|) ≤ 8/10^11 :=
  close_row 1214 (p:=r1214Packed) (d:=r1214Den) (b:=3693) r1214Bits r1214Scale (by decide) r1214S0N2708
#print axioms r1214
end HopfSpec.MixedReport.FrozenRows.RowBatch
