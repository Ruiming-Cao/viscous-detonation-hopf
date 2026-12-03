import Round2uBatch0737P0
import Round2uBatch0737P1
import Round2uBatch0737P2
import Round2uBatch0737P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0737S0N1536 : Budget r0737Packed 737 r0737Den 0 1536 1412 := @join r0737Packed 737 r0737Den 0 768 768 115 1297 r0737Part0 r0737Part1
private theorem r0737S1536N1172 : Budget r0737Packed 737 r0737Den 1536 1172 1408 := @join r0737Packed 737 r0737Den 1536 768 404 1383 25 r0737Part2 r0737Part3
private theorem r0737S0N2708 : Budget r0737Packed 737 r0737Den 0 2708 2820 := @join r0737Packed 737 r0737Den 0 1536 1172 1412 1408 r0737S0N1536 r0737S1536N1172
theorem r0737 : (∑ j : Row, |coeff 737 j|) ≤ 8/10^11 :=
  close_row 737 (p:=r0737Packed) (d:=r0737Den) (b:=2820) r0737Bits r0737Scale (by decide) r0737S0N2708
#print axioms r0737
end HopfSpec.MixedReport.FrozenRows.RowBatch
