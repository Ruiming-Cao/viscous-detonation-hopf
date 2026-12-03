import Round2uBatch0038P0
import Round2uBatch0038P1
import Round2uBatch0038P2
import Round2uBatch0038P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0038S0N1536 : Budget r0038Packed 38 r0038Den 0 1536 4451 := @join r0038Packed 38 r0038Den 0 768 768 2213 2238 r0038Part0 r0038Part1
private theorem r0038S1536N1172 : Budget r0038Packed 38 r0038Den 1536 1172 2329 := @join r0038Packed 38 r0038Den 1536 768 404 2304 25 r0038Part2 r0038Part3
private theorem r0038S0N2708 : Budget r0038Packed 38 r0038Den 0 2708 6780 := @join r0038Packed 38 r0038Den 0 1536 1172 4451 2329 r0038S0N1536 r0038S1536N1172
theorem r0038 : (∑ j : Row, |coeff 38 j|) ≤ 8/10^11 :=
  close_row 38 (p:=r0038Packed) (d:=r0038Den) (b:=6780) r0038Bits r0038Scale (by decide) r0038S0N2708
#print axioms r0038
end HopfSpec.MixedReport.FrozenRows.RowBatch
