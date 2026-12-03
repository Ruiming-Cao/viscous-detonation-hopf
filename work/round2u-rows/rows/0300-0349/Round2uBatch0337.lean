import Round2uBatch0337P0
import Round2uBatch0337P1
import Round2uBatch0337P2
import Round2uBatch0337P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0337S0N1536 : Budget r0337Packed 337 r0337Den 0 1536 2159 := @join r0337Packed 337 r0337Den 0 768 768 746 1413 r0337Part0 r0337Part1
private theorem r0337S1536N1172 : Budget r0337Packed 337 r0337Den 1536 1172 1362 := @join r0337Packed 337 r0337Den 1536 768 404 1337 25 r0337Part2 r0337Part3
private theorem r0337S0N2708 : Budget r0337Packed 337 r0337Den 0 2708 3521 := @join r0337Packed 337 r0337Den 0 1536 1172 2159 1362 r0337S0N1536 r0337S1536N1172
theorem r0337 : (∑ j : Row, |coeff 337 j|) ≤ 8/10^11 :=
  close_row 337 (p:=r0337Packed) (d:=r0337Den) (b:=3521) r0337Bits r0337Scale (by decide) r0337S0N2708
#print axioms r0337
end HopfSpec.MixedReport.FrozenRows.RowBatch
