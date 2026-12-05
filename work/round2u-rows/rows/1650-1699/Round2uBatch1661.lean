import Round2uBatch1661P0
import Round2uBatch1661P1
import Round2uBatch1661P2
import Round2uBatch1661P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1661S0N1536 : Budget r1661Packed 1661 r1661Den 0 1536 96 := @join r1661Packed 1661 r1661Den 0 768 768 48 48 r1661Part0 r1661Part1
private theorem r1661S1536N1172 : Budget r1661Packed 1661 r1661Den 1536 1172 1186 := @join r1661Packed 1661 r1661Den 1536 768 404 1161 25 r1661Part2 r1661Part3
private theorem r1661S0N2708 : Budget r1661Packed 1661 r1661Den 0 2708 1282 := @join r1661Packed 1661 r1661Den 0 1536 1172 96 1186 r1661S0N1536 r1661S1536N1172
theorem r1661 : (∑ j : Row, |coeff 1661 j|) ≤ 8/10^11 :=
  close_row 1661 (p:=r1661Packed) (d:=r1661Den) (b:=1282) r1661Bits r1661Scale (by decide) r1661S0N2708
#print axioms r1661
end HopfSpec.MixedReport.FrozenRows.RowBatch
