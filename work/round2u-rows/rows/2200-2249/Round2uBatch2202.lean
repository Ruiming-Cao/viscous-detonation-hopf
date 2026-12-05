import Round2uBatch2202P0
import Round2uBatch2202P1
import Round2uBatch2202P2
import Round2uBatch2202P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2202S0N1536 : Budget r2202Packed 2202 r2202Den 0 1536 96 := @join r2202Packed 2202 r2202Den 0 768 768 48 48 r2202Part0 r2202Part1
private theorem r2202S1536N1172 : Budget r2202Packed 2202 r2202Den 1536 1172 205 := @join r2202Packed 2202 r2202Den 1536 768 404 172 33 r2202Part2 r2202Part3
private theorem r2202S0N2708 : Budget r2202Packed 2202 r2202Den 0 2708 301 := @join r2202Packed 2202 r2202Den 0 1536 1172 96 205 r2202S0N1536 r2202S1536N1172
theorem r2202 : (∑ j : Row, |coeff 2202 j|) ≤ 8/10^11 :=
  close_row 2202 (p:=r2202Packed) (d:=r2202Den) (b:=301) r2202Bits r2202Scale (by decide) r2202S0N2708
#print axioms r2202
end HopfSpec.MixedReport.FrozenRows.RowBatch
