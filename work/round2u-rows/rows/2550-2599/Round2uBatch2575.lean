import Round2uBatch2575P0
import Round2uBatch2575P1
import Round2uBatch2575P2
import Round2uBatch2575P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2575S0N1536 : Budget r2575Packed 2575 r2575Den 0 1536 96 := @join r2575Packed 2575 r2575Den 0 768 768 48 48 r2575Part0 r2575Part1
private theorem r2575S1536N1172 : Budget r2575Packed 2575 r2575Den 1536 1172 557 := @join r2575Packed 2575 r2575Den 1536 768 404 48 509 r2575Part2 r2575Part3
private theorem r2575S0N2708 : Budget r2575Packed 2575 r2575Den 0 2708 653 := @join r2575Packed 2575 r2575Den 0 1536 1172 96 557 r2575S0N1536 r2575S1536N1172
theorem r2575 : (∑ j : Row, |coeff 2575 j|) ≤ 8/10^11 :=
  close_row 2575 (p:=r2575Packed) (d:=r2575Den) (b:=653) r2575Bits r2575Scale (by decide) r2575S0N2708
#print axioms r2575
end HopfSpec.MixedReport.FrozenRows.RowBatch
