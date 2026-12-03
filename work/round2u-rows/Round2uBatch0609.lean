import Round2uBatch0609P0
import Round2uBatch0609P1
import Round2uBatch0609P2
import Round2uBatch0609P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0609S0N1536 : Budget r0609Packed 609 r0609Den 0 1536 1667 := @join r0609Packed 609 r0609Den 0 768 768 331 1336 r0609Part0 r0609Part1
private theorem r0609S1536N1172 : Budget r0609Packed 609 r0609Den 1536 1172 1347 := @join r0609Packed 609 r0609Den 1536 768 404 1322 25 r0609Part2 r0609Part3
private theorem r0609S0N2708 : Budget r0609Packed 609 r0609Den 0 2708 3014 := @join r0609Packed 609 r0609Den 0 1536 1172 1667 1347 r0609S0N1536 r0609S1536N1172
theorem r0609 : (∑ j : Row, |coeff 609 j|) ≤ 8/10^11 :=
  close_row 609 (p:=r0609Packed) (d:=r0609Den) (b:=3014) r0609Bits r0609Scale (by decide) r0609S0N2708
#print axioms r0609
end HopfSpec.MixedReport.FrozenRows.RowBatch
