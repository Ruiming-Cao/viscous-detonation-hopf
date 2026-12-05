import Round2uBatch0927P0
import Round2uBatch0927P1
import Round2uBatch0927P2
import Round2uBatch0927P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0927S0N1536 : Budget r0927Packed 927 r0927Den 0 1536 712 := @join r0927Packed 927 r0927Den 0 768 768 48 664 r0927Part0 r0927Part1
private theorem r0927S1536N1172 : Budget r0927Packed 927 r0927Den 1536 1172 777 := @join r0927Packed 927 r0927Den 1536 768 404 752 25 r0927Part2 r0927Part3
private theorem r0927S0N2708 : Budget r0927Packed 927 r0927Den 0 2708 1489 := @join r0927Packed 927 r0927Den 0 1536 1172 712 777 r0927S0N1536 r0927S1536N1172
theorem r0927 : (∑ j : Row, |coeff 927 j|) ≤ 8/10^11 :=
  close_row 927 (p:=r0927Packed) (d:=r0927Den) (b:=1489) r0927Bits r0927Scale (by decide) r0927S0N2708
#print axioms r0927
end HopfSpec.MixedReport.FrozenRows.RowBatch
