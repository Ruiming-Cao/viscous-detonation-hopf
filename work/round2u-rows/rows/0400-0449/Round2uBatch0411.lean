import Round2uBatch0411P0
import Round2uBatch0411P1
import Round2uBatch0411P2
import Round2uBatch0411P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0411S0N1536 : Budget r0411Packed 411 r0411Den 0 1536 1175 := @join r0411Packed 411 r0411Den 0 768 768 410 765 r0411Part0 r0411Part1
private theorem r0411S1536N1172 : Budget r0411Packed 411 r0411Den 1536 1172 759 := @join r0411Packed 411 r0411Den 1536 768 404 734 25 r0411Part2 r0411Part3
private theorem r0411S0N2708 : Budget r0411Packed 411 r0411Den 0 2708 1934 := @join r0411Packed 411 r0411Den 0 1536 1172 1175 759 r0411S0N1536 r0411S1536N1172
theorem r0411 : (∑ j : Row, |coeff 411 j|) ≤ 8/10^11 :=
  close_row 411 (p:=r0411Packed) (d:=r0411Den) (b:=1934) r0411Bits r0411Scale (by decide) r0411S0N2708
#print axioms r0411
end HopfSpec.MixedReport.FrozenRows.RowBatch
