import Round2uBatch2626P0
import Round2uBatch2626P1
import Round2uBatch2626P2
import Round2uBatch2626P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2626S0N1536 : Budget r2626Packed 2626 r2626Den 0 1536 96 := @join r2626Packed 2626 r2626Den 0 768 768 48 48 r2626Part0 r2626Part1
private theorem r2626S1536N1172 : Budget r2626Packed 2626 r2626Den 1536 1172 2996 := @join r2626Packed 2626 r2626Den 1536 768 404 48 2948 r2626Part2 r2626Part3
private theorem r2626S0N2708 : Budget r2626Packed 2626 r2626Den 0 2708 3092 := @join r2626Packed 2626 r2626Den 0 1536 1172 96 2996 r2626S0N1536 r2626S1536N1172
theorem r2626 : (∑ j : Row, |coeff 2626 j|) ≤ 8/10^11 :=
  close_row 2626 (p:=r2626Packed) (d:=r2626Den) (b:=3092) r2626Bits r2626Scale (by decide) r2626S0N2708
#print axioms r2626
end HopfSpec.MixedReport.FrozenRows.RowBatch
