import Round2uBatch0373P0
import Round2uBatch0373P1
import Round2uBatch0373P2
import Round2uBatch0373P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0373S0N1536 : Budget r0373Packed 373 r0373Den 0 1536 2070 := @join r0373Packed 373 r0373Den 0 768 768 689 1381 r0373Part0 r0373Part1
private theorem r0373S1536N1172 : Budget r0373Packed 373 r0373Den 1536 1172 1510 := @join r0373Packed 373 r0373Den 1536 768 404 1485 25 r0373Part2 r0373Part3
private theorem r0373S0N2708 : Budget r0373Packed 373 r0373Den 0 2708 3580 := @join r0373Packed 373 r0373Den 0 1536 1172 2070 1510 r0373S0N1536 r0373S1536N1172
theorem r0373 : (∑ j : Row, |coeff 373 j|) ≤ 8/10^11 :=
  close_row 373 (p:=r0373Packed) (d:=r0373Den) (b:=3580) r0373Bits r0373Scale (by decide) r0373S0N2708
#print axioms r0373
end HopfSpec.MixedReport.FrozenRows.RowBatch
