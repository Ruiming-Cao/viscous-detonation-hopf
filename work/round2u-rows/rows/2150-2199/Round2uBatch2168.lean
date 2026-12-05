import Round2uBatch2168P0
import Round2uBatch2168P1
import Round2uBatch2168P2
import Round2uBatch2168P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2168S0N1536 : Budget r2168Packed 2168 r2168Den 0 1536 96 := @join r2168Packed 2168 r2168Den 0 768 768 48 48 r2168Part0 r2168Part1
private theorem r2168S1536N1172 : Budget r2168Packed 2168 r2168Den 1536 1172 109 := @join r2168Packed 2168 r2168Den 1536 768 404 84 25 r2168Part2 r2168Part3
private theorem r2168S0N2708 : Budget r2168Packed 2168 r2168Den 0 2708 205 := @join r2168Packed 2168 r2168Den 0 1536 1172 96 109 r2168S0N1536 r2168S1536N1172
theorem r2168 : (∑ j : Row, |coeff 2168 j|) ≤ 8/10^11 :=
  close_row 2168 (p:=r2168Packed) (d:=r2168Den) (b:=205) r2168Bits r2168Scale (by decide) r2168S0N2708
#print axioms r2168
end HopfSpec.MixedReport.FrozenRows.RowBatch
