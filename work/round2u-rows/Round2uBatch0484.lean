import Round2uBatch0484P0
import Round2uBatch0484P1
import Round2uBatch0484P2
import Round2uBatch0484P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0484S0N1536 : Budget r0484Packed 484 r0484Den 0 1536 820 := @join r0484Packed 484 r0484Den 0 768 768 235 585 r0484Part0 r0484Part1
private theorem r0484S1536N1172 : Budget r0484Packed 484 r0484Den 1536 1172 633 := @join r0484Packed 484 r0484Den 1536 768 404 608 25 r0484Part2 r0484Part3
private theorem r0484S0N2708 : Budget r0484Packed 484 r0484Den 0 2708 1453 := @join r0484Packed 484 r0484Den 0 1536 1172 820 633 r0484S0N1536 r0484S1536N1172
theorem r0484 : (∑ j : Row, |coeff 484 j|) ≤ 8/10^11 :=
  close_row 484 (p:=r0484Packed) (d:=r0484Den) (b:=1453) r0484Bits r0484Scale (by decide) r0484S0N2708
#print axioms r0484
end HopfSpec.MixedReport.FrozenRows.RowBatch
