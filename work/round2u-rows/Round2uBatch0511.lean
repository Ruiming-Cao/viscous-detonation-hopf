import Round2uBatch0511P0
import Round2uBatch0511P1
import Round2uBatch0511P2
import Round2uBatch0511P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0511S0N1536 : Budget r0511Packed 511 r0511Den 0 1536 1058 := @join r0511Packed 511 r0511Den 0 768 768 319 739 r0511Part0 r0511Part1
private theorem r0511S1536N1172 : Budget r0511Packed 511 r0511Den 1536 1172 806 := @join r0511Packed 511 r0511Den 1536 768 404 781 25 r0511Part2 r0511Part3
private theorem r0511S0N2708 : Budget r0511Packed 511 r0511Den 0 2708 1864 := @join r0511Packed 511 r0511Den 0 1536 1172 1058 806 r0511S0N1536 r0511S1536N1172
theorem r0511 : (∑ j : Row, |coeff 511 j|) ≤ 8/10^11 :=
  close_row 511 (p:=r0511Packed) (d:=r0511Den) (b:=1864) r0511Bits r0511Scale (by decide) r0511S0N2708
#print axioms r0511
end HopfSpec.MixedReport.FrozenRows.RowBatch
