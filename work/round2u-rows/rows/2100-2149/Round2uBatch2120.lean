import Round2uBatch2120P0
import Round2uBatch2120P1
import Round2uBatch2120P2
import Round2uBatch2120P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2120S0N1536 : Budget r2120Packed 2120 r2120Den 0 1536 96 := @join r2120Packed 2120 r2120Den 0 768 768 48 48 r2120Part0 r2120Part1
private theorem r2120S1536N1172 : Budget r2120Packed 2120 r2120Den 1536 1172 151 := @join r2120Packed 2120 r2120Den 1536 768 404 126 25 r2120Part2 r2120Part3
private theorem r2120S0N2708 : Budget r2120Packed 2120 r2120Den 0 2708 247 := @join r2120Packed 2120 r2120Den 0 1536 1172 96 151 r2120S0N1536 r2120S1536N1172
theorem r2120 : (∑ j : Row, |coeff 2120 j|) ≤ 8/10^11 :=
  close_row 2120 (p:=r2120Packed) (d:=r2120Den) (b:=247) r2120Bits r2120Scale (by decide) r2120S0N2708
#print axioms r2120
end HopfSpec.MixedReport.FrozenRows.RowBatch
