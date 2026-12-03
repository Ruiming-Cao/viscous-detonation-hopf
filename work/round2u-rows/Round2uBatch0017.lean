import Round2uBatch0017P0
import Round2uBatch0017P1
import Round2uBatch0017P2
import Round2uBatch0017P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0017S0N1536 : Budget r0017Packed 17 r0017Den 0 1536 2564 := @join r0017Packed 17 r0017Den 0 768 768 1219 1345 r0017Part0 r0017Part1
private theorem r0017S1536N1172 : Budget r0017Packed 17 r0017Den 1536 1172 1431 := @join r0017Packed 17 r0017Den 1536 768 404 1406 25 r0017Part2 r0017Part3
private theorem r0017S0N2708 : Budget r0017Packed 17 r0017Den 0 2708 3995 := @join r0017Packed 17 r0017Den 0 1536 1172 2564 1431 r0017S0N1536 r0017S1536N1172
theorem r0017 : (∑ j : Row, |coeff 17 j|) ≤ 8/10^11 :=
  close_row 17 (p:=r0017Packed) (d:=r0017Den) (b:=3995) r0017Bits r0017Scale (by decide) r0017S0N2708
#print axioms r0017
end HopfSpec.MixedReport.FrozenRows.RowBatch
