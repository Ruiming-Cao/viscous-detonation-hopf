import Round2uBatch1153P0
import Round2uBatch1153P1
import Round2uBatch1153P2
import Round2uBatch1153P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1153S0N1536 : Budget r1153Packed 1153 r1153Den 0 1536 772 := @join r1153Packed 1153 r1153Den 0 768 768 48 724 r1153Part0 r1153Part1
private theorem r1153S1536N1172 : Budget r1153Packed 1153 r1153Den 1536 1172 1323 := @join r1153Packed 1153 r1153Den 1536 768 404 1298 25 r1153Part2 r1153Part3
private theorem r1153S0N2708 : Budget r1153Packed 1153 r1153Den 0 2708 2095 := @join r1153Packed 1153 r1153Den 0 1536 1172 772 1323 r1153S0N1536 r1153S1536N1172
theorem r1153 : (∑ j : Row, |coeff 1153 j|) ≤ 8/10^11 :=
  close_row 1153 (p:=r1153Packed) (d:=r1153Den) (b:=2095) r1153Bits r1153Scale (by decide) r1153S0N2708
#print axioms r1153
end HopfSpec.MixedReport.FrozenRows.RowBatch
