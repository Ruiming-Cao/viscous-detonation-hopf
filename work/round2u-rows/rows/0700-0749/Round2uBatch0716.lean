import Round2uBatch0716P0
import Round2uBatch0716P1
import Round2uBatch0716P2
import Round2uBatch0716P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0716S0N1536 : Budget r0716Packed 716 r0716Den 0 1536 675 := @join r0716Packed 716 r0716Den 0 768 768 87 588 r0716Part0 r0716Part1
private theorem r0716S1536N1172 : Budget r0716Packed 716 r0716Den 1536 1172 578 := @join r0716Packed 716 r0716Den 1536 768 404 553 25 r0716Part2 r0716Part3
private theorem r0716S0N2708 : Budget r0716Packed 716 r0716Den 0 2708 1253 := @join r0716Packed 716 r0716Den 0 1536 1172 675 578 r0716S0N1536 r0716S1536N1172
theorem r0716 : (∑ j : Row, |coeff 716 j|) ≤ 8/10^11 :=
  close_row 716 (p:=r0716Packed) (d:=r0716Den) (b:=1253) r0716Bits r0716Scale (by decide) r0716S0N2708
#print axioms r0716
end HopfSpec.MixedReport.FrozenRows.RowBatch
