import Round2uBatch2159P0
import Round2uBatch2159P1
import Round2uBatch2159P2
import Round2uBatch2159P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2159S0N1536 : Budget r2159Packed 2159 r2159Den 0 1536 96 := @join r2159Packed 2159 r2159Den 0 768 768 48 48 r2159Part0 r2159Part1
private theorem r2159S1536N1172 : Budget r2159Packed 2159 r2159Den 1536 1172 145 := @join r2159Packed 2159 r2159Den 1536 768 404 120 25 r2159Part2 r2159Part3
private theorem r2159S0N2708 : Budget r2159Packed 2159 r2159Den 0 2708 241 := @join r2159Packed 2159 r2159Den 0 1536 1172 96 145 r2159S0N1536 r2159S1536N1172
theorem r2159 : (∑ j : Row, |coeff 2159 j|) ≤ 8/10^11 :=
  close_row 2159 (p:=r2159Packed) (d:=r2159Den) (b:=241) r2159Bits r2159Scale (by decide) r2159S0N2708
#print axioms r2159
end HopfSpec.MixedReport.FrozenRows.RowBatch
