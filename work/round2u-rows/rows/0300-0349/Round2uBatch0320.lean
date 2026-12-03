import Round2uBatch0320P0
import Round2uBatch0320P1
import Round2uBatch0320P2
import Round2uBatch0320P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0320S0N1536 : Budget r0320Packed 320 r0320Den 0 1536 909 := @join r0320Packed 320 r0320Den 0 768 768 341 568 r0320Part0 r0320Part1
private theorem r0320S1536N1172 : Budget r0320Packed 320 r0320Den 1536 1172 642 := @join r0320Packed 320 r0320Den 1536 768 404 617 25 r0320Part2 r0320Part3
private theorem r0320S0N2708 : Budget r0320Packed 320 r0320Den 0 2708 1551 := @join r0320Packed 320 r0320Den 0 1536 1172 909 642 r0320S0N1536 r0320S1536N1172
theorem r0320 : (∑ j : Row, |coeff 320 j|) ≤ 8/10^11 :=
  close_row 320 (p:=r0320Packed) (d:=r0320Den) (b:=1551) r0320Bits r0320Scale (by decide) r0320S0N2708
#print axioms r0320
end HopfSpec.MixedReport.FrozenRows.RowBatch
