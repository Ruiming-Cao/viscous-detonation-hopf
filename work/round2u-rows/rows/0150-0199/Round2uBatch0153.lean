import Round2uBatch0153P0
import Round2uBatch0153P1
import Round2uBatch0153P2
import Round2uBatch0153P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0153S0N1536 : Budget r0153Packed 153 r0153Den 0 1536 2332 := @join r0153Packed 153 r0153Den 0 768 768 1044 1288 r0153Part0 r0153Part1
private theorem r0153S1536N1172 : Budget r0153Packed 153 r0153Den 1536 1172 1424 := @join r0153Packed 153 r0153Den 1536 768 404 1399 25 r0153Part2 r0153Part3
private theorem r0153S0N2708 : Budget r0153Packed 153 r0153Den 0 2708 3756 := @join r0153Packed 153 r0153Den 0 1536 1172 2332 1424 r0153S0N1536 r0153S1536N1172
theorem r0153 : (∑ j : Row, |coeff 153 j|) ≤ 8/10^11 :=
  close_row 153 (p:=r0153Packed) (d:=r0153Den) (b:=3756) r0153Bits r0153Scale (by decide) r0153S0N2708
#print axioms r0153
end HopfSpec.MixedReport.FrozenRows.RowBatch
