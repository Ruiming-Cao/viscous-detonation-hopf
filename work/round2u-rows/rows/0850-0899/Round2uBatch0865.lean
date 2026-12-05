import Round2uBatch0865P0
import Round2uBatch0865P1
import Round2uBatch0865P2
import Round2uBatch0865P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0865S0N1536 : Budget r0865Packed 865 r0865Den 0 1536 1236 := @join r0865Packed 865 r0865Den 0 768 768 48 1188 r0865Part0 r0865Part1
private theorem r0865S1536N1172 : Budget r0865Packed 865 r0865Den 1536 1172 1369 := @join r0865Packed 865 r0865Den 1536 768 404 1344 25 r0865Part2 r0865Part3
private theorem r0865S0N2708 : Budget r0865Packed 865 r0865Den 0 2708 2605 := @join r0865Packed 865 r0865Den 0 1536 1172 1236 1369 r0865S0N1536 r0865S1536N1172
theorem r0865 : (∑ j : Row, |coeff 865 j|) ≤ 8/10^11 :=
  close_row 865 (p:=r0865Packed) (d:=r0865Den) (b:=2605) r0865Bits r0865Scale (by decide) r0865S0N2708
#print axioms r0865
end HopfSpec.MixedReport.FrozenRows.RowBatch
