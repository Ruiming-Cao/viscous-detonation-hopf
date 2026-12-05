import Round2uBatch2171P0
import Round2uBatch2171P1
import Round2uBatch2171P2
import Round2uBatch2171P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2171S0N1536 : Budget r2171Packed 2171 r2171Den 0 1536 96 := @join r2171Packed 2171 r2171Den 0 768 768 48 48 r2171Part0 r2171Part1
private theorem r2171S1536N1172 : Budget r2171Packed 2171 r2171Den 1536 1172 142 := @join r2171Packed 2171 r2171Den 1536 768 404 117 25 r2171Part2 r2171Part3
private theorem r2171S0N2708 : Budget r2171Packed 2171 r2171Den 0 2708 238 := @join r2171Packed 2171 r2171Den 0 1536 1172 96 142 r2171S0N1536 r2171S1536N1172
theorem r2171 : (∑ j : Row, |coeff 2171 j|) ≤ 8/10^11 :=
  close_row 2171 (p:=r2171Packed) (d:=r2171Den) (b:=238) r2171Bits r2171Scale (by decide) r2171S0N2708
#print axioms r2171
end HopfSpec.MixedReport.FrozenRows.RowBatch
