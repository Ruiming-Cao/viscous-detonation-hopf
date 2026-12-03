import Round2uBatch0013P0
import Round2uBatch0013P1
import Round2uBatch0013P2
import Round2uBatch0013P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0013S0N1536 : Budget r0013Packed 13 r0013Den 0 1536 2619 := @join r0013Packed 13 r0013Den 0 768 768 1224 1395 r0013Part0 r0013Part1
private theorem r0013S1536N1172 : Budget r0013Packed 13 r0013Den 1536 1172 1372 := @join r0013Packed 13 r0013Den 1536 768 404 1347 25 r0013Part2 r0013Part3
private theorem r0013S0N2708 : Budget r0013Packed 13 r0013Den 0 2708 3991 := @join r0013Packed 13 r0013Den 0 1536 1172 2619 1372 r0013S0N1536 r0013S1536N1172
theorem r0013 : (∑ j : Row, |coeff 13 j|) ≤ 8/10^11 :=
  close_row 13 (p:=r0013Packed) (d:=r0013Den) (b:=3991) r0013Bits r0013Scale (by decide) r0013S0N2708
#print axioms r0013
end HopfSpec.MixedReport.FrozenRows.RowBatch
