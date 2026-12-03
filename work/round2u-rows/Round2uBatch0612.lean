import Round2uBatch0612P0
import Round2uBatch0612P1
import Round2uBatch0612P2
import Round2uBatch0612P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0612S0N1536 : Budget r0612Packed 612 r0612Den 0 1536 723 := @join r0612Packed 612 r0612Den 0 768 768 154 569 r0612Part0 r0612Part1
private theorem r0612S1536N1172 : Budget r0612Packed 612 r0612Den 1536 1172 610 := @join r0612Packed 612 r0612Den 1536 768 404 585 25 r0612Part2 r0612Part3
private theorem r0612S0N2708 : Budget r0612Packed 612 r0612Den 0 2708 1333 := @join r0612Packed 612 r0612Den 0 1536 1172 723 610 r0612S0N1536 r0612S1536N1172
theorem r0612 : (∑ j : Row, |coeff 612 j|) ≤ 8/10^11 :=
  close_row 612 (p:=r0612Packed) (d:=r0612Den) (b:=1333) r0612Bits r0612Scale (by decide) r0612S0N2708
#print axioms r0612
end HopfSpec.MixedReport.FrozenRows.RowBatch
