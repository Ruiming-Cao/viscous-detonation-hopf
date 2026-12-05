import Round2uBatch1612P0
import Round2uBatch1612P1
import Round2uBatch1612P2
import Round2uBatch1612P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1612S0N1536 : Budget r1612Packed 1612 r1612Den 0 1536 96 := @join r1612Packed 1612 r1612Den 0 768 768 48 48 r1612Part0 r1612Part1
private theorem r1612S1536N1172 : Budget r1612Packed 1612 r1612Den 1536 1172 518 := @join r1612Packed 1612 r1612Den 1536 768 404 493 25 r1612Part2 r1612Part3
private theorem r1612S0N2708 : Budget r1612Packed 1612 r1612Den 0 2708 614 := @join r1612Packed 1612 r1612Den 0 1536 1172 96 518 r1612S0N1536 r1612S1536N1172
theorem r1612 : (∑ j : Row, |coeff 1612 j|) ≤ 8/10^11 :=
  close_row 1612 (p:=r1612Packed) (d:=r1612Den) (b:=614) r1612Bits r1612Scale (by decide) r1612S0N2708
#print axioms r1612
end HopfSpec.MixedReport.FrozenRows.RowBatch
