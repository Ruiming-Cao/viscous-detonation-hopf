import Round2uBatch2661P0
import Round2uBatch2661P1
import Round2uBatch2661P2
import Round2uBatch2661P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2661S0N1536 : Budget r2661Packed 2661 r2661Den 0 1536 96 := @join r2661Packed 2661 r2661Den 0 768 768 48 48 r2661Part0 r2661Part1
private theorem r2661S1536N1172 : Budget r2661Packed 2661 r2661Den 1536 1172 1360 := @join r2661Packed 2661 r2661Den 1536 768 404 48 1312 r2661Part2 r2661Part3
private theorem r2661S0N2708 : Budget r2661Packed 2661 r2661Den 0 2708 1456 := @join r2661Packed 2661 r2661Den 0 1536 1172 96 1360 r2661S0N1536 r2661S1536N1172
theorem r2661 : (∑ j : Row, |coeff 2661 j|) ≤ 8/10^11 :=
  close_row 2661 (p:=r2661Packed) (d:=r2661Den) (b:=1456) r2661Bits r2661Scale (by decide) r2661S0N2708
#print axioms r2661
end HopfSpec.MixedReport.FrozenRows.RowBatch
