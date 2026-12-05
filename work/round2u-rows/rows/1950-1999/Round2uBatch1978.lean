import Round2uBatch1978P0
import Round2uBatch1978P1
import Round2uBatch1978P2
import Round2uBatch1978P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1978S0N1536 : Budget r1978Packed 1978 r1978Den 0 1536 96 := @join r1978Packed 1978 r1978Den 0 768 768 48 48 r1978Part0 r1978Part1
private theorem r1978S1536N1172 : Budget r1978Packed 1978 r1978Den 1536 1172 722 := @join r1978Packed 1978 r1978Den 1536 768 404 696 26 r1978Part2 r1978Part3
private theorem r1978S0N2708 : Budget r1978Packed 1978 r1978Den 0 2708 818 := @join r1978Packed 1978 r1978Den 0 1536 1172 96 722 r1978S0N1536 r1978S1536N1172
theorem r1978 : (∑ j : Row, |coeff 1978 j|) ≤ 8/10^11 :=
  close_row 1978 (p:=r1978Packed) (d:=r1978Den) (b:=818) r1978Bits r1978Scale (by decide) r1978S0N2708
#print axioms r1978
end HopfSpec.MixedReport.FrozenRows.RowBatch
