import Round2uBatch0575P0
import Round2uBatch0575P1
import Round2uBatch0575P2
import Round2uBatch0575P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0575S0N1536 : Budget r0575Packed 575 r0575Den 0 1536 1034 := @join r0575Packed 575 r0575Den 0 768 768 255 779 r0575Part0 r0575Part1
private theorem r0575S1536N1172 : Budget r0575Packed 575 r0575Den 1536 1172 793 := @join r0575Packed 575 r0575Den 1536 768 404 768 25 r0575Part2 r0575Part3
private theorem r0575S0N2708 : Budget r0575Packed 575 r0575Den 0 2708 1827 := @join r0575Packed 575 r0575Den 0 1536 1172 1034 793 r0575S0N1536 r0575S1536N1172
theorem r0575 : (∑ j : Row, |coeff 575 j|) ≤ 8/10^11 :=
  close_row 575 (p:=r0575Packed) (d:=r0575Den) (b:=1827) r0575Bits r0575Scale (by decide) r0575S0N2708
#print axioms r0575
end HopfSpec.MixedReport.FrozenRows.RowBatch
