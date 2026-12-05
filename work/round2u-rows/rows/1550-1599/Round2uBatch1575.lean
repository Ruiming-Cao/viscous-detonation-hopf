import Round2uBatch1575P0
import Round2uBatch1575P1
import Round2uBatch1575P2
import Round2uBatch1575P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1575S0N1536 : Budget r1575Packed 1575 r1575Den 0 1536 96 := @join r1575Packed 1575 r1575Den 0 768 768 48 48 r1575Part0 r1575Part1
private theorem r1575S1536N1172 : Budget r1575Packed 1575 r1575Den 1536 1172 741 := @join r1575Packed 1575 r1575Den 1536 768 404 716 25 r1575Part2 r1575Part3
private theorem r1575S0N2708 : Budget r1575Packed 1575 r1575Den 0 2708 837 := @join r1575Packed 1575 r1575Den 0 1536 1172 96 741 r1575S0N1536 r1575S1536N1172
theorem r1575 : (∑ j : Row, |coeff 1575 j|) ≤ 8/10^11 :=
  close_row 1575 (p:=r1575Packed) (d:=r1575Den) (b:=837) r1575Bits r1575Scale (by decide) r1575S0N2708
#print axioms r1575
end HopfSpec.MixedReport.FrozenRows.RowBatch
