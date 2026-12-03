import Round2uBatch0657P0
import Round2uBatch0657P1
import Round2uBatch0657P2
import Round2uBatch0657P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0657S0N1536 : Budget r0657Packed 657 r0657Den 0 1536 1530 := @join r0657Packed 657 r0657Den 0 768 768 243 1287 r0657Part0 r0657Part1
private theorem r0657S1536N1172 : Budget r0657Packed 657 r0657Den 1536 1172 1412 := @join r0657Packed 657 r0657Den 1536 768 404 1387 25 r0657Part2 r0657Part3
private theorem r0657S0N2708 : Budget r0657Packed 657 r0657Den 0 2708 2942 := @join r0657Packed 657 r0657Den 0 1536 1172 1530 1412 r0657S0N1536 r0657S1536N1172
theorem r0657 : (∑ j : Row, |coeff 657 j|) ≤ 8/10^11 :=
  close_row 657 (p:=r0657Packed) (d:=r0657Den) (b:=2942) r0657Bits r0657Scale (by decide) r0657S0N2708
#print axioms r0657
end HopfSpec.MixedReport.FrozenRows.RowBatch
