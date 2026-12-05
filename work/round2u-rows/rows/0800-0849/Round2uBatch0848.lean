import Round2uBatch0848P0
import Round2uBatch0848P1
import Round2uBatch0848P2
import Round2uBatch0848P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0848S0N1536 : Budget r0848Packed 848 r0848Den 0 1536 593 := @join r0848Packed 848 r0848Den 0 768 768 48 545 r0848Part0 r0848Part1
private theorem r0848S1536N1172 : Budget r0848Packed 848 r0848Den 1536 1172 632 := @join r0848Packed 848 r0848Den 1536 768 404 607 25 r0848Part2 r0848Part3
private theorem r0848S0N2708 : Budget r0848Packed 848 r0848Den 0 2708 1225 := @join r0848Packed 848 r0848Den 0 1536 1172 593 632 r0848S0N1536 r0848S1536N1172
theorem r0848 : (∑ j : Row, |coeff 848 j|) ≤ 8/10^11 :=
  close_row 848 (p:=r0848Packed) (d:=r0848Den) (b:=1225) r0848Bits r0848Scale (by decide) r0848S0N2708
#print axioms r0848
end HopfSpec.MixedReport.FrozenRows.RowBatch
