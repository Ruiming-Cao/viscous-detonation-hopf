import Round2uBatch0700P0
import Round2uBatch0700P1
import Round2uBatch0700P2
import Round2uBatch0700P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0700S0N1536 : Budget r0700Packed 700 r0700Den 0 1536 668 := @join r0700Packed 700 r0700Den 0 768 768 95 573 r0700Part0 r0700Part1
private theorem r0700S1536N1172 : Budget r0700Packed 700 r0700Den 1536 1172 619 := @join r0700Packed 700 r0700Den 1536 768 404 594 25 r0700Part2 r0700Part3
private theorem r0700S0N2708 : Budget r0700Packed 700 r0700Den 0 2708 1287 := @join r0700Packed 700 r0700Den 0 1536 1172 668 619 r0700S0N1536 r0700S1536N1172
theorem r0700 : (∑ j : Row, |coeff 700 j|) ≤ 8/10^11 :=
  close_row 700 (p:=r0700Packed) (d:=r0700Den) (b:=1287) r0700Bits r0700Scale (by decide) r0700S0N2708
#print axioms r0700
end HopfSpec.MixedReport.FrozenRows.RowBatch
