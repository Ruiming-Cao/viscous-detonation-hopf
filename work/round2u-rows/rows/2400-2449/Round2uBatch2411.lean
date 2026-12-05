import Round2uBatch2411P0
import Round2uBatch2411P1
import Round2uBatch2411P2
import Round2uBatch2411P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2411S0N1536 : Budget r2411Packed 2411 r2411Den 0 1536 96 := @join r2411Packed 2411 r2411Den 0 768 768 48 48 r2411Part0 r2411Part1
private theorem r2411S1536N1172 : Budget r2411Packed 2411 r2411Den 1536 1172 796 := @join r2411Packed 2411 r2411Den 1536 768 404 48 748 r2411Part2 r2411Part3
private theorem r2411S0N2708 : Budget r2411Packed 2411 r2411Den 0 2708 892 := @join r2411Packed 2411 r2411Den 0 1536 1172 96 796 r2411S0N1536 r2411S1536N1172
theorem r2411 : (∑ j : Row, |coeff 2411 j|) ≤ 8/10^11 :=
  close_row 2411 (p:=r2411Packed) (d:=r2411Den) (b:=892) r2411Bits r2411Scale (by decide) r2411S0N2708
#print axioms r2411
end HopfSpec.MixedReport.FrozenRows.RowBatch
