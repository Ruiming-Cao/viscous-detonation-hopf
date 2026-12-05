import Round2uBatch2702P0
import Round2uBatch2702P1
import Round2uBatch2702P2
import Round2uBatch2702P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2702S0N1536 : Budget r2702Packed 2702 r2702Den 0 1536 96 := @join r2702Packed 2702 r2702Den 0 768 768 48 48 r2702Part0 r2702Part1
private theorem r2702S1536N1172 : Budget r2702Packed 2702 r2702Den 1536 1172 74 := @join r2702Packed 2702 r2702Den 1536 768 404 48 26 r2702Part2 r2702Part3
private theorem r2702S0N2708 : Budget r2702Packed 2702 r2702Den 0 2708 170 := @join r2702Packed 2702 r2702Den 0 1536 1172 96 74 r2702S0N1536 r2702S1536N1172
theorem r2702 : (∑ j : Row, |coeff 2702 j|) ≤ 8/10^11 :=
  close_row 2702 (p:=r2702Packed) (d:=r2702Den) (b:=170) r2702Bits r2702Scale (by decide) r2702S0N2708
#print axioms r2702
end HopfSpec.MixedReport.FrozenRows.RowBatch
