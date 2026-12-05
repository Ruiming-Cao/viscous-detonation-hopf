import Round2uBatch2688P0
import Round2uBatch2688P1
import Round2uBatch2688P2
import Round2uBatch2688P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2688S0N1536 : Budget r2688Packed 2688 r2688Den 0 1536 0 := @join r2688Packed 2688 r2688Den 0 768 768 0 0 r2688Part0 r2688Part1
private theorem r2688S1536N1172 : Budget r2688Packed 2688 r2688Den 1536 1172 0 := @join r2688Packed 2688 r2688Den 1536 768 404 0 0 r2688Part2 r2688Part3
private theorem r2688S0N2708 : Budget r2688Packed 2688 r2688Den 0 2708 0 := @join r2688Packed 2688 r2688Den 0 1536 1172 0 0 r2688S0N1536 r2688S1536N1172
theorem r2688 : (∑ j : Row, |coeff 2688 j|) ≤ 8/10^11 :=
  close_row 2688 (p:=r2688Packed) (d:=r2688Den) (b:=0) r2688Bits r2688Scale (by decide) r2688S0N2708
#print axioms r2688
end HopfSpec.MixedReport.FrozenRows.RowBatch
