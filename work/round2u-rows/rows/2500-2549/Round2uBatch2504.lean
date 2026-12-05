import Round2uBatch2504P0
import Round2uBatch2504P1
import Round2uBatch2504P2
import Round2uBatch2504P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2504S0N1536 : Budget r2504Packed 2504 r2504Den 0 1536 96 := @join r2504Packed 2504 r2504Den 0 768 768 48 48 r2504Part0 r2504Part1
private theorem r2504S1536N1172 : Budget r2504Packed 2504 r2504Den 1536 1172 1109 := @join r2504Packed 2504 r2504Den 1536 768 404 48 1061 r2504Part2 r2504Part3
private theorem r2504S0N2708 : Budget r2504Packed 2504 r2504Den 0 2708 1205 := @join r2504Packed 2504 r2504Den 0 1536 1172 96 1109 r2504S0N1536 r2504S1536N1172
theorem r2504 : (∑ j : Row, |coeff 2504 j|) ≤ 8/10^11 :=
  close_row 2504 (p:=r2504Packed) (d:=r2504Den) (b:=1205) r2504Bits r2504Scale (by decide) r2504S0N2708
#print axioms r2504
end HopfSpec.MixedReport.FrozenRows.RowBatch
