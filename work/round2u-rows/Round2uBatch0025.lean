import Round2uBatch0025P0
import Round2uBatch0025P1
import Round2uBatch0025P2
import Round2uBatch0025P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0025S0N1536 : Budget r0025Packed 25 r0025Den 0 1536 2569 := @join r0025Packed 25 r0025Den 0 768 768 1208 1361 r0025Part0 r0025Part1
private theorem r0025S1536N1172 : Budget r0025Packed 25 r0025Den 1536 1172 1480 := @join r0025Packed 25 r0025Den 1536 768 404 1455 25 r0025Part2 r0025Part3
private theorem r0025S0N2708 : Budget r0025Packed 25 r0025Den 0 2708 4049 := @join r0025Packed 25 r0025Den 0 1536 1172 2569 1480 r0025S0N1536 r0025S1536N1172
theorem r0025 : (∑ j : Row, |coeff 25 j|) ≤ 8/10^11 :=
  close_row 25 (p:=r0025Packed) (d:=r0025Den) (b:=4049) r0025Bits r0025Scale (by decide) r0025S0N2708
#print axioms r0025
end HopfSpec.MixedReport.FrozenRows.RowBatch
