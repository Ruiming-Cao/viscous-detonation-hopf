import Round2uBatch0392P0
import Round2uBatch0392P1
import Round2uBatch0392P2
import Round2uBatch0392P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0392S0N1536 : Budget r0392Packed 392 r0392Den 0 1536 862 := @join r0392Packed 392 r0392Den 0 768 768 298 564 r0392Part0 r0392Part1
private theorem r0392S1536N1172 : Budget r0392Packed 392 r0392Den 1536 1172 606 := @join r0392Packed 392 r0392Den 1536 768 404 581 25 r0392Part2 r0392Part3
private theorem r0392S0N2708 : Budget r0392Packed 392 r0392Den 0 2708 1468 := @join r0392Packed 392 r0392Den 0 1536 1172 862 606 r0392S0N1536 r0392S1536N1172
theorem r0392 : (∑ j : Row, |coeff 392 j|) ≤ 8/10^11 :=
  close_row 392 (p:=r0392Packed) (d:=r0392Den) (b:=1468) r0392Bits r0392Scale (by decide) r0392S0N2708
#print axioms r0392
end HopfSpec.MixedReport.FrozenRows.RowBatch
