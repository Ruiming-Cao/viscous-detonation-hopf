import Round2uBatch1797P0
import Round2uBatch1797P1
import Round2uBatch1797P2
import Round2uBatch1797P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1797S0N1536 : Budget r1797Packed 1797 r1797Den 0 1536 96 := @join r1797Packed 1797 r1797Den 0 768 768 48 48 r1797Part0 r1797Part1
private theorem r1797S1536N1172 : Budget r1797Packed 1797 r1797Den 1536 1172 848 := @join r1797Packed 1797 r1797Den 1536 768 404 823 25 r1797Part2 r1797Part3
private theorem r1797S0N2708 : Budget r1797Packed 1797 r1797Den 0 2708 944 := @join r1797Packed 1797 r1797Den 0 1536 1172 96 848 r1797S0N1536 r1797S1536N1172
theorem r1797 : (∑ j : Row, |coeff 1797 j|) ≤ 8/10^11 :=
  close_row 1797 (p:=r1797Packed) (d:=r1797Den) (b:=944) r1797Bits r1797Scale (by decide) r1797S0N2708
#print axioms r1797
end HopfSpec.MixedReport.FrozenRows.RowBatch
