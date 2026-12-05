import Round2uBatch2150P0
import Round2uBatch2150P1
import Round2uBatch2150P2
import Round2uBatch2150P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2150S0N1536 : Budget r2150Packed 2150 r2150Den 0 1536 96 := @join r2150Packed 2150 r2150Den 0 768 768 48 48 r2150Part0 r2150Part1
private theorem r2150S1536N1172 : Budget r2150Packed 2150 r2150Den 1536 1172 301 := @join r2150Packed 2150 r2150Den 1536 768 404 276 25 r2150Part2 r2150Part3
private theorem r2150S0N2708 : Budget r2150Packed 2150 r2150Den 0 2708 397 := @join r2150Packed 2150 r2150Den 0 1536 1172 96 301 r2150S0N1536 r2150S1536N1172
theorem r2150 : (∑ j : Row, |coeff 2150 j|) ≤ 8/10^11 :=
  close_row 2150 (p:=r2150Packed) (d:=r2150Den) (b:=397) r2150Bits r2150Scale (by decide) r2150S0N2708
#print axioms r2150
end HopfSpec.MixedReport.FrozenRows.RowBatch
