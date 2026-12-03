import Round2uBatch0332P0
import Round2uBatch0332P1
import Round2uBatch0332P2
import Round2uBatch0332P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0332S0N1536 : Budget r0332Packed 332 r0332Den 0 1536 888 := @join r0332Packed 332 r0332Den 0 768 768 333 555 r0332Part0 r0332Part1
private theorem r0332S1536N1172 : Budget r0332Packed 332 r0332Den 1536 1172 626 := @join r0332Packed 332 r0332Den 1536 768 404 601 25 r0332Part2 r0332Part3
private theorem r0332S0N2708 : Budget r0332Packed 332 r0332Den 0 2708 1514 := @join r0332Packed 332 r0332Den 0 1536 1172 888 626 r0332S0N1536 r0332S1536N1172
theorem r0332 : (∑ j : Row, |coeff 332 j|) ≤ 8/10^11 :=
  close_row 332 (p:=r0332Packed) (d:=r0332Den) (b:=1514) r0332Bits r0332Scale (by decide) r0332S0N2708
#print axioms r0332
end HopfSpec.MixedReport.FrozenRows.RowBatch
