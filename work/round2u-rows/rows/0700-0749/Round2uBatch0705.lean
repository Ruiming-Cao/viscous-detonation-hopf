import Round2uBatch0705P0
import Round2uBatch0705P1
import Round2uBatch0705P2
import Round2uBatch0705P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0705S0N1536 : Budget r0705Packed 705 r0705Den 0 1536 1538 := @join r0705Packed 705 r0705Den 0 768 768 176 1362 r0705Part0 r0705Part1
private theorem r0705S1536N1172 : Budget r0705Packed 705 r0705Den 1536 1172 1485 := @join r0705Packed 705 r0705Den 1536 768 404 1460 25 r0705Part2 r0705Part3
private theorem r0705S0N2708 : Budget r0705Packed 705 r0705Den 0 2708 3023 := @join r0705Packed 705 r0705Den 0 1536 1172 1538 1485 r0705S0N1536 r0705S1536N1172
theorem r0705 : (∑ j : Row, |coeff 705 j|) ≤ 8/10^11 :=
  close_row 705 (p:=r0705Packed) (d:=r0705Den) (b:=3023) r0705Bits r0705Scale (by decide) r0705S0N2708
#print axioms r0705
end HopfSpec.MixedReport.FrozenRows.RowBatch
