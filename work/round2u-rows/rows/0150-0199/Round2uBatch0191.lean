import Round2uBatch0191P0
import Round2uBatch0191P1
import Round2uBatch0191P2
import Round2uBatch0191P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0191S0N1536 : Budget r0191Packed 191 r0191Den 0 1536 1325 := @join r0191Packed 191 r0191Den 0 768 768 603 722 r0191Part0 r0191Part1
private theorem r0191S1536N1172 : Budget r0191Packed 191 r0191Den 1536 1172 797 := @join r0191Packed 191 r0191Den 1536 768 404 772 25 r0191Part2 r0191Part3
private theorem r0191S0N2708 : Budget r0191Packed 191 r0191Den 0 2708 2122 := @join r0191Packed 191 r0191Den 0 1536 1172 1325 797 r0191S0N1536 r0191S1536N1172
theorem r0191 : (∑ j : Row, |coeff 191 j|) ≤ 8/10^11 :=
  close_row 191 (p:=r0191Packed) (d:=r0191Den) (b:=2122) r0191Bits r0191Scale (by decide) r0191S0N2708
#print axioms r0191
end HopfSpec.MixedReport.FrozenRows.RowBatch
