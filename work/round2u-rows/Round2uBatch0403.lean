import Round2uBatch0403P0
import Round2uBatch0403P1
import Round2uBatch0403P2
import Round2uBatch0403P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0403S0N1536 : Budget r0403Packed 403 r0403Den 0 1536 1204 := @join r0403Packed 403 r0403Den 0 768 768 423 781 r0403Part0 r0403Part1
private theorem r0403S1536N1172 : Budget r0403Packed 403 r0403Den 1536 1172 769 := @join r0403Packed 403 r0403Den 1536 768 404 744 25 r0403Part2 r0403Part3
private theorem r0403S0N2708 : Budget r0403Packed 403 r0403Den 0 2708 1973 := @join r0403Packed 403 r0403Den 0 1536 1172 1204 769 r0403S0N1536 r0403S1536N1172
theorem r0403 : (∑ j : Row, |coeff 403 j|) ≤ 8/10^11 :=
  close_row 403 (p:=r0403Packed) (d:=r0403Den) (b:=1973) r0403Bits r0403Scale (by decide) r0403S0N2708
#print axioms r0403
end HopfSpec.MixedReport.FrozenRows.RowBatch
