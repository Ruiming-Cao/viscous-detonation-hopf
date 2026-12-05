import Round2uBatch0797P0
import Round2uBatch0797P1
import Round2uBatch0797P2
import Round2uBatch0797P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0797S0N1536 : Budget r0797Packed 797 r0797Den 0 1536 1371 := @join r0797Packed 797 r0797Den 0 768 768 48 1323 r0797Part0 r0797Part1
private theorem r0797S1536N1172 : Budget r0797Packed 797 r0797Den 1536 1172 1407 := @join r0797Packed 797 r0797Den 1536 768 404 1382 25 r0797Part2 r0797Part3
private theorem r0797S0N2708 : Budget r0797Packed 797 r0797Den 0 2708 2778 := @join r0797Packed 797 r0797Den 0 1536 1172 1371 1407 r0797S0N1536 r0797S1536N1172
theorem r0797 : (∑ j : Row, |coeff 797 j|) ≤ 8/10^11 :=
  close_row 797 (p:=r0797Packed) (d:=r0797Den) (b:=2778) r0797Bits r0797Scale (by decide) r0797S0N2708
#print axioms r0797
end HopfSpec.MixedReport.FrozenRows.RowBatch
