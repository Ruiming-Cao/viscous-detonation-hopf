import Round2uBatch1044P0
import Round2uBatch1044P1
import Round2uBatch1044P2
import Round2uBatch1044P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1044S0N1536 : Budget r1044Packed 1044 r1044Den 0 1536 449 := @join r1044Packed 1044 r1044Den 0 768 768 48 401 r1044Part0 r1044Part1
private theorem r1044S1536N1172 : Budget r1044Packed 1044 r1044Den 1536 1172 630 := @join r1044Packed 1044 r1044Den 1536 768 404 605 25 r1044Part2 r1044Part3
private theorem r1044S0N2708 : Budget r1044Packed 1044 r1044Den 0 2708 1079 := @join r1044Packed 1044 r1044Den 0 1536 1172 449 630 r1044S0N1536 r1044S1536N1172
theorem r1044 : (∑ j : Row, |coeff 1044 j|) ≤ 8/10^11 :=
  close_row 1044 (p:=r1044Packed) (d:=r1044Den) (b:=1079) r1044Bits r1044Scale (by decide) r1044S0N2708
#print axioms r1044
end HopfSpec.MixedReport.FrozenRows.RowBatch
