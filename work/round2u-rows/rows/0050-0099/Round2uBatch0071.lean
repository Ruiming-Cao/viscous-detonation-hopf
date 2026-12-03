import Round2uBatch0071P0
import Round2uBatch0071P1
import Round2uBatch0071P2
import Round2uBatch0071P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0071S0N1536 : Budget r0071Packed 71 r0071Den 0 1536 1492 := @join r0071Packed 71 r0071Den 0 768 768 703 789 r0071Part0 r0071Part1
private theorem r0071S1536N1172 : Budget r0071Packed 71 r0071Den 1536 1172 764 := @join r0071Packed 71 r0071Den 1536 768 404 739 25 r0071Part2 r0071Part3
private theorem r0071S0N2708 : Budget r0071Packed 71 r0071Den 0 2708 2256 := @join r0071Packed 71 r0071Den 0 1536 1172 1492 764 r0071S0N1536 r0071S1536N1172
theorem r0071 : (∑ j : Row, |coeff 71 j|) ≤ 8/10^11 :=
  close_row 71 (p:=r0071Packed) (d:=r0071Den) (b:=2256) r0071Bits r0071Scale (by decide) r0071S0N2708
#print axioms r0071
end HopfSpec.MixedReport.FrozenRows.RowBatch
