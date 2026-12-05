import Round2uBatch1099P0
import Round2uBatch1099P1
import Round2uBatch1099P2
import Round2uBatch1099P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1099S0N1536 : Budget r1099Packed 1099 r1099Den 0 1536 533 := @join r1099Packed 1099 r1099Den 0 768 768 48 485 r1099Part0 r1099Part1
private theorem r1099S1536N1172 : Budget r1099Packed 1099 r1099Den 1536 1172 779 := @join r1099Packed 1099 r1099Den 1536 768 404 754 25 r1099Part2 r1099Part3
private theorem r1099S0N2708 : Budget r1099Packed 1099 r1099Den 0 2708 1312 := @join r1099Packed 1099 r1099Den 0 1536 1172 533 779 r1099S0N1536 r1099S1536N1172
theorem r1099 : (∑ j : Row, |coeff 1099 j|) ≤ 8/10^11 :=
  close_row 1099 (p:=r1099Packed) (d:=r1099Den) (b:=1312) r1099Bits r1099Scale (by decide) r1099S0N2708
#print axioms r1099
end HopfSpec.MixedReport.FrozenRows.RowBatch
