import Round2uBatch2647P0
import Round2uBatch2647P1
import Round2uBatch2647P2
import Round2uBatch2647P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2647S0N1536 : Budget r2647Packed 2647 r2647Den 0 1536 96 := @join r2647Packed 2647 r2647Den 0 768 768 48 48 r2647Part0 r2647Part1
private theorem r2647S1536N1172 : Budget r2647Packed 2647 r2647Den 1536 1172 1121 := @join r2647Packed 2647 r2647Den 1536 768 404 48 1073 r2647Part2 r2647Part3
private theorem r2647S0N2708 : Budget r2647Packed 2647 r2647Den 0 2708 1217 := @join r2647Packed 2647 r2647Den 0 1536 1172 96 1121 r2647S0N1536 r2647S1536N1172
theorem r2647 : (∑ j : Row, |coeff 2647 j|) ≤ 8/10^11 :=
  close_row 2647 (p:=r2647Packed) (d:=r2647Den) (b:=1217) r2647Bits r2647Scale (by decide) r2647S0N2708
#print axioms r2647
end HopfSpec.MixedReport.FrozenRows.RowBatch
