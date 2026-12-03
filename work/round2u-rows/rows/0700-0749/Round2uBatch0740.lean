import Round2uBatch0740P0
import Round2uBatch0740P1
import Round2uBatch0740P2
import Round2uBatch0740P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0740S0N1536 : Budget r0740Packed 740 r0740Den 0 1536 682 := @join r0740Packed 740 r0740Den 0 768 768 75 607 r0740Part0 r0740Part1
private theorem r0740S1536N1172 : Budget r0740Packed 740 r0740Den 1536 1172 583 := @join r0740Packed 740 r0740Den 1536 768 404 558 25 r0740Part2 r0740Part3
private theorem r0740S0N2708 : Budget r0740Packed 740 r0740Den 0 2708 1265 := @join r0740Packed 740 r0740Den 0 1536 1172 682 583 r0740S0N1536 r0740S1536N1172
theorem r0740 : (∑ j : Row, |coeff 740 j|) ≤ 8/10^11 :=
  close_row 740 (p:=r0740Packed) (d:=r0740Den) (b:=1265) r0740Bits r0740Scale (by decide) r0740S0N2708
#print axioms r0740
end HopfSpec.MixedReport.FrozenRows.RowBatch
