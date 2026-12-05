import Round2uBatch1150P0
import Round2uBatch1150P1
import Round2uBatch1150P2
import Round2uBatch1150P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1150S0N1536 : Budget r1150Packed 1150 r1150Den 0 1536 1330 := @join r1150Packed 1150 r1150Den 0 768 768 48 1282 r1150Part0 r1150Part1
private theorem r1150S1536N1172 : Budget r1150Packed 1150 r1150Den 1536 1172 2445 := @join r1150Packed 1150 r1150Den 1536 768 404 2420 25 r1150Part2 r1150Part3
private theorem r1150S0N2708 : Budget r1150Packed 1150 r1150Den 0 2708 3775 := @join r1150Packed 1150 r1150Den 0 1536 1172 1330 2445 r1150S0N1536 r1150S1536N1172
theorem r1150 : (∑ j : Row, |coeff 1150 j|) ≤ 8/10^11 :=
  close_row 1150 (p:=r1150Packed) (d:=r1150Den) (b:=3775) r1150Bits r1150Scale (by decide) r1150S0N2708
#print axioms r1150
end HopfSpec.MixedReport.FrozenRows.RowBatch
